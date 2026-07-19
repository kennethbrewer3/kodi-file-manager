import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:path/path.dart' as p;
import 'package:serverpod/serverpod.dart';

/// Downloads and caches media artwork (posters, fanart, etc.) from remote URLs.
///
/// Default directory is under the media mount so development wipe-on-restart
/// can clear cached images without touching video files.
class ArtworkImageService {
  ArtworkImageService({String? imageDirectory})
      : imageDirectory = imageDirectory ??
            Platform.environment['ARTWORK_IMAGE_DIR'] ??
            '/media/.kfm_artwork';

  final String imageDirectory;

  Directory get _dir => Directory(imageDirectory);

  Future<void> ensureDirectory() async {
    if (!await _dir.exists()) {
      await _dir.create(recursive: true);
    }
  }

  Future<Artwork> ensureDownloaded(Session session, Artwork artwork) async {
    final url = artwork.url.trim();
    if (url.isEmpty) return artwork;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return artwork;
    }

    final hasFile = artwork.localImagePath != null &&
        await File(artwork.localImagePath!).exists();
    if (hasFile) {
      return artwork;
    }

    try {
      return await _downloadAndPersist(session, artwork, url);
    } on AppException catch (e) {
      session.log(
        'Skipping artwork image (${artwork.aspect}): ${e.message}',
        level: LogLevel.warning,
      );
      return artwork;
    }
  }

  Future<void> ensureDownloadedForMedia(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
  }) async {
    final rows = await Artwork.db.find(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
      orderBy: (t) => t.sortOrder,
    );
    // Import only a few display images — NFOs often list dozens of thumbs/fanarts
    // and downloading them all makes batch upload hit client timeouts.
    for (final artwork in _selectImportDownloads(rows)) {
      await ensureDownloaded(session, artwork);
    }
  }

  /// Prefer poster/cover/thumb; skip fanart flood; cap total downloads per media.
  List<Artwork> _selectImportDownloads(List<Artwork> rows) {
    const preferredAspects = ['poster', 'cover', 'thumb'];
    final selected = <Artwork>[];
    for (final aspect in preferredAspects) {
      for (final art in rows) {
        // Prefer show/movie-level art (no season) for TV show posters.
        if (art.season != null) continue;
        if (art.aspect.toLowerCase() == aspect) {
          selected.add(art);
          break;
        }
      }
    }
    if (selected.isEmpty) {
      for (final art in rows) {
        if (art.aspect.toLowerCase() == 'fanart') continue;
        selected.add(art);
        break;
      }
    }
    // Also pull one season poster if present (helps season UI after import).
    for (final art in rows) {
      if (art.season == null) continue;
      if (art.aspect.toLowerCase() == 'fanart') continue;
      if (selected.any((s) => s.id == art.id)) continue;
      selected.add(art);
      break;
    }
    return selected.take(3).toList();
  }

  Future<void> deleteLocalFiles(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
  }) async {
    final rows = await Artwork.db.find(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    for (final artwork in rows) {
      final path = artwork.localImagePath;
      if (path == null) continue;
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    }
  }

  Future<ByteData?> readImageBytes(Artwork artwork) async {
    final path = artwork.localImagePath;
    if (path == null) return null;
    final file = File(path);
    if (!await file.exists()) return null;
    final bytes = await file.readAsBytes();
    return ByteData.sublistView(Uint8List.fromList(bytes));
  }

  /// Prefers poster, then cover, then thumb.
  /// When [season] is null, only non-season artwork is considered (show/movie level).
  Future<Artwork?> findPosterArtwork(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    int? season,
  }) async {
    final rows = await Artwork.db.find(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
      orderBy: (t) => t.sortOrder,
    );
    final withFile = <Artwork>[];
    for (final art in rows) {
      if (!_seasonMatches(art.season, season)) continue;
      if (art.localImagePath == null) continue;
      if (!await File(art.localImagePath!).exists()) continue;
      withFile.add(art);
    }
    if (withFile.isEmpty) return null;

    for (final preferred in const ['poster', 'cover', 'thumb']) {
      for (final art in withFile) {
        if (art.aspect.toLowerCase() == preferred) return art;
      }
    }
    for (final art in withFile) {
      if (art.aspect.toLowerCase() != 'fanart') return art;
    }
    return withFile.first;
  }

  Future<ByteData?> readPosterBytes(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    int? season,
  }) async {
    final artwork = await findPosterArtwork(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      season: season,
    );
    if (artwork == null) return null;
    return readImageBytes(artwork);
  }

  Future<Set<int>> mediaIdsWithLocalPoster(
    Session session, {
    required MediaKind mediaKind,
  }) async {
    final rows = await Artwork.db.find(
      session,
      where: (t) => t.mediaKind.equals(mediaKind),
    );
    final ids = <int>{};
    for (final art in rows) {
      // TV show list posters are show-level only (season art is separate).
      if (mediaKind == MediaKind.tvShow && art.season != null) continue;
      if (art.localImagePath == null) continue;
      if (art.aspect.toLowerCase() == 'fanart') continue;
      if (!await File(art.localImagePath!).exists()) continue;
      ids.add(art.mediaId);
    }
    return ids;
  }

  Future<Set<int>> seasonsWithLocalPoster(
    Session session,
    int tvShowId,
  ) async {
    final rows = await Artwork.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.tvShow) & t.mediaId.equals(tvShowId),
    );
    final seasons = <int>{};
    for (final art in rows) {
      if (art.season == null) continue;
      if (art.localImagePath == null) continue;
      if (art.aspect.toLowerCase() == 'fanart') continue;
      if (!await File(art.localImagePath!).exists()) continue;
      seasons.add(art.season!);
    }
    return seasons;
  }

  /// Replace the display image by downloading [url].
  Future<Artwork> setImageFromUrl(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required String url,
    int? season,
    String? aspect,
  }) async {
    final trimmed = url.trim();
    if (trimmed.isEmpty) {
      throw AppException(message: 'Image URL is empty');
    }
    if (!trimmed.startsWith('http://') && !trimmed.startsWith('https://')) {
      throw AppException(
        message: 'Image URL must start with http:// or https://',
        details: trimmed,
      );
    }

    final resolvedAspect = aspect ?? _defaultAspect(mediaKind);
    final artwork = await _getOrCreateDisplayArtwork(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      season: season,
      aspect: resolvedAspect,
    );
    artwork.url = trimmed;
    await Artwork.db.updateRow(session, artwork);
    return _downloadAndPersist(session, artwork, trimmed);
  }

  /// Replace the display image from uploaded bytes.
  Future<Artwork> saveUploadedImage(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required List<int> bytes,
    String? contentType,
    String? fileName,
    int? season,
    String? aspect,
  }) async {
    if (bytes.isEmpty) {
      throw AppException(message: 'Uploaded image was empty');
    }
    final resolvedAspect = aspect ?? _defaultAspect(mediaKind);
    final artwork = await _getOrCreateDisplayArtwork(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      season: season,
      aspect: resolvedAspect,
    );
    final hint = fileName ?? 'upload.jpg';
    if (artwork.url.trim().isEmpty) {
      artwork.url = 'upload://$hint';
    }
    return _persistBytes(
      session,
      artwork,
      bytes: bytes,
      contentType: contentType,
      sourceHint: hint,
    );
  }

  Future<int> deleteAllImages() async {
    if (!await _dir.exists()) return 0;
    var count = 0;
    await for (final entity in _dir.list(recursive: true)) {
      if (entity is File) {
        await entity.delete();
        count++;
      }
    }
    return count;
  }

  String _defaultAspect(MediaKind mediaKind) {
    switch (mediaKind) {
      case MediaKind.episode:
        return 'thumb';
      case MediaKind.movie:
      case MediaKind.tvShow:
      case MediaKind.musicVideo:
      case MediaKind.album:
      case MediaKind.artist:
        return 'poster';
    }
  }

  bool _seasonMatches(int? artSeason, int? wanted) {
    if (wanted == null) return artSeason == null;
    return artSeason == wanted;
  }

  Future<Artwork> _getOrCreateDisplayArtwork(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    int? season,
    required String aspect,
  }) async {
    final rows = await Artwork.db.find(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
      orderBy: (t) => t.sortOrder,
    );

    for (final preferred in [aspect, 'poster', 'cover', 'thumb']) {
      for (final art in rows) {
        if (!_seasonMatches(art.season, season)) continue;
        if (art.aspect.toLowerCase() == preferred) return art;
      }
    }

    return Artwork.db.insertRow(
      session,
      Artwork(
        mediaKind: mediaKind,
        mediaId: mediaId,
        aspect: aspect,
        season: season,
        url: '',
        sortOrder: 0,
      ),
    );
  }

  Future<Artwork> _downloadAndPersist(
    Session session,
    Artwork artwork,
    String url,
  ) async {
    try {
      await ensureDirectory();
      final response = await http.get(
        Uri.parse(url),
        headers: const {
          'User-Agent': 'kodi_file_manager/1.0',
          'Accept': 'image/*,*/*',
        },
      ).timeout(const Duration(seconds: 20));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AppException(
          message: 'Failed to download artwork',
          details: 'HTTP ${response.statusCode}',
        );
      }
      if (response.bodyBytes.isEmpty) {
        throw AppException(message: 'Downloaded artwork was empty');
      }

      final contentType =
          response.headers['content-type']?.split(';').first.trim();
      return _persistBytes(
        session,
        artwork,
        bytes: response.bodyBytes,
        contentType: contentType,
        sourceHint: url,
      );
    } on AppException {
      rethrow;
    } catch (e, stack) {
      session.log(
        'Error downloading artwork (${artwork.aspect}): $e',
        level: LogLevel.warning,
        stackTrace: stack,
      );
      throw AppException(
        message: 'Error downloading artwork',
        details: '$e',
      );
    }
  }

  Future<Artwork> _persistBytes(
    Session session,
    Artwork artwork, {
    required List<int> bytes,
    String? contentType,
    required String sourceHint,
  }) async {
    await ensureDirectory();
    final ext = _extensionFor(contentType, sourceHint);
    final safeAspect = artwork.aspect.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    final seasonPart =
        artwork.season == null ? '' : '_s${artwork.season}';
    final filePath = p.join(
      imageDirectory,
      '${artwork.mediaKind.name}_${artwork.mediaId}$seasonPart'
      '_${artwork.id}_$safeAspect$ext',
    );
    await File(filePath).writeAsBytes(bytes, flush: true);

    if (artwork.localImagePath != null &&
        artwork.localImagePath != filePath &&
        await File(artwork.localImagePath!).exists()) {
      await File(artwork.localImagePath!).delete();
    }

    artwork.localImagePath = filePath;
    artwork.imageContentType = contentType ?? 'image/jpeg';
    return Artwork.db.updateRow(session, artwork);
  }

  String _extensionFor(String? contentType, String url) {
    switch (contentType) {
      case 'image/png':
        return '.png';
      case 'image/webp':
        return '.webp';
      case 'image/gif':
        return '.gif';
      case 'image/jpeg':
      case 'image/jpg':
        return '.jpg';
    }
    final lower = url.toLowerCase();
    if (lower.contains('.png')) return '.png';
    if (lower.contains('.webp')) return '.webp';
    if (lower.contains('.gif')) return '.gif';
    return '.jpg';
  }
}
