import 'dart:io';
import 'dart:typed_data';

import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/artwork/artwork_image_service.dart';
import 'package:kodi_file_manager_server/src/services/library/library_path_service.dart';
import 'package:kodi_file_manager_server/src/services/nfo/nfo_parser.dart';
import 'package:kodi_file_manager_server/src/services/nfo/nfo_writer.dart';
import 'package:kodi_file_manager_server/src/services/nfo/parsed_nfo.dart';
import 'package:kodi_file_manager_server/src/services/person/person_image_service.dart';
import 'package:kodi_file_manager_server/src/services/srt/srt_download_service.dart';
import 'package:kodi_file_manager_server/src/services/srt/srt_service.dart';
import 'package:path/path.dart' as p;
import 'package:serverpod/serverpod.dart';

class MediaRepository {
  MediaRepository({
    NfoParser? nfoParser,
    NfoWriter? nfoWriter,
    SrtService? srtService,
    SrtDownloadService? srtDownloadService,
    LibraryPathService? libraryPathService,
    PersonImageService? personImageService,
    ArtworkImageService? artworkImageService,
  })  : _nfoParser = nfoParser ?? NfoParser(),
        _nfoWriter = nfoWriter ?? NfoWriter(),
        _srtService = srtService ?? SrtService(),
        _srtDownload = srtDownloadService ?? SrtDownloadService(),
        _library = libraryPathService ?? LibraryPathService(),
        _personImages = personImageService ?? PersonImageService(),
        _artworkImages = artworkImageService ?? ArtworkImageService();

  final NfoParser _nfoParser;
  final NfoWriter _nfoWriter;
  final SrtService _srtService;
  final SrtDownloadService _srtDownload;
  final LibraryPathService _library;
  final PersonImageService _personImages;
  final ArtworkImageService _artworkImages;

  Future<ImportResult> importNfo(Session session, String nfoPath) async {
    final xml = await _library.readTextFile(session, nfoPath);
    return importNfoContent(
      session,
      content: xml,
      fileName: p.basename(nfoPath),
      logicalPath: nfoPath,
    );
  }

  /// Import NFO XML content without requiring the file on the server disk.
  /// [logicalPath] is stored for later export; defaults to `/media/<fileName>`.
  Future<ImportResult> importNfoContent(
    Session session, {
    required String content,
    required String fileName,
    String? logicalPath,
  }) async {
    final xml = content.trim();
    if (xml.isEmpty) {
      throw AppException(message: 'NFO content is empty', details: fileName);
    }

    final path = logicalPath ??
        p.join(LibraryPathService.dockerMediaMount, p.basename(fileName));
    final rootType = _nfoParser.detectRootType(xml);

    switch (rootType) {
      case 'tvshow':
        return _importTvShow(session, path, xml);
      case 'episodedetails':
        return _importEpisode(session, path, xml);
      case 'movie':
        return _importMovie(session, path, xml);
      case 'musicvideo':
        return _importMusicVideo(session, path, xml);
      case 'album':
        return _importAlbum(session, path, xml);
      case 'artist':
        return _importArtist(session, path, xml);
      default:
        throw AppException(message: 'Unsupported NFO type', details: rootType);
    }
  }

  /// Bulk import NFO uploads. TV shows are processed before episodes.
  Future<ImportBatchResult> importNfoBatch(
    Session session,
    List<NfoUpload> uploads,
  ) async {
    final prepared = <({NfoUpload upload, String rootType})>[];
    final items = <ImportItemResult>[];

    for (final upload in uploads) {
      try {
        final rootType = _nfoParser.detectRootType(upload.content);
        prepared.add((upload: upload, rootType: rootType));
      } catch (e) {
        items.add(
          ImportItemResult(
            fileName: upload.fileName,
            success: false,
            error: '$e',
          ),
        );
      }
    }

    int rank(String rootType) {
      switch (rootType) {
        case 'tvshow':
          return 0;
        case 'movie':
          return 1;
        case 'musicvideo':
          return 1;
        case 'album':
          return 1;
        case 'artist':
          return 1;
        case 'episodedetails':
          return 2;
        default:
          return 3;
      }
    }

    prepared.sort((a, b) => rank(a.rootType).compareTo(rank(b.rootType)));

    var successCount = items.where((i) => i.success).length;
    var failureCount = items.where((i) => !i.success).length;

    for (final entry in prepared) {
      try {
        final result = await importNfoContent(
          session,
          content: entry.upload.content,
          fileName: entry.upload.fileName,
        );
        items.add(
          ImportItemResult(
            fileName: entry.upload.fileName,
            success: true,
            result: result,
          ),
        );
        successCount++;
      } catch (e) {
        items.add(
          ImportItemResult(
            fileName: entry.upload.fileName,
            success: false,
            error: '$e',
          ),
        );
        failureCount++;
      }
    }

    return ImportBatchResult(
      items: items,
      successCount: successCount,
      failureCount: failureCount,
    );
  }

  Future<ImportResult> _importTvShow(
    Session session,
    String nfoPath,
    String xml,
  ) async {
    final parsed = _nfoParser.parseTvShow(xml);
    final now = DateTime.now().toUtc();

    final existing = await TvShow.db.findFirstRow(
      session,
      where: (t) => t.nfoPath.equals(nfoPath),
    );

    final tvShow = TvShow(
      id: existing?.id,
      title: parsed.title,
      sortTitle: parsed.sortTitle,
      originalTitle: parsed.originalTitle,
      showTitle: parsed.showTitle,
      plot: parsed.plot,
      outline: parsed.outline,
      tagline: parsed.tagline,
      mpaa: parsed.mpaa,
      certification: parsed.certification,
      studio: parsed.studio,
      genres: parsed.genres,
      tags: parsed.tags,
      premiered: parsed.premiered,
      year: parsed.year,
      status: parsed.status,
      runtime: parsed.runtime,
      userrating: parsed.userrating,
      top250: parsed.top250,
      seasonCount: parsed.seasonCount,
      episodeCount: parsed.episodeCount,
      displaySeason: parsed.displaySeason,
      displayEpisode: parsed.displayEpisode,
      playcount: parsed.playcount,
      lastPlayed: parsed.lastPlayed,
      dateAdded: parsed.dateAdded,
      trailer: parsed.trailer,
      code: parsed.code,
      aired: parsed.aired,
      kodiId: parsed.kodiId,
      episodeGuideUrl: parsed.episodeGuideUrl,
      episodeGuideCache: parsed.episodeGuideCache,
      nfoPath: nfoPath,
      directoryPath: p.dirname(nfoPath),
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final saved = existing == null
        ? await TvShow.db.insertRow(session, tvShow)
        : await TvShow.db.updateRow(session, tvShow);

    await _replaceRelated(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      ratings: parsed.ratings,
      artwork: parsed.artwork,
      externalIds: parsed.externalIds,
      credits: parsed.credits,
    );

    await _artworkImages.ensureDownloadedForMedia(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
    );

    await NamedSeason.db.deleteWhere(
      session,
      where: (t) => t.tvShowId.equals(saved.id!),
    );
    for (final season in parsed.namedSeasons) {
      await NamedSeason.db.insertRow(
        session,
        NamedSeason(
          tvShowId: saved.id!,
          number: season.number,
          name: season.name,
        ),
      );
    }

    await _upsertSnapshot(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      filePath: nfoPath,
      originalXml: xml,
    );

    return ImportResult(
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      nfoPath: nfoPath,
      title: saved.title,
      created: existing == null,
    );
  }

  Future<ImportResult> _importEpisode(
    Session session,
    String nfoPath,
    String xml,
  ) async {
    final parsed = _nfoParser.parseEpisode(xml);
    final now = DateTime.now().toUtc();

    final tvShow = await _resolveTvShowForEpisode(session, nfoPath, parsed);
    final existing = await Episode.db.findFirstRow(
      session,
      where: (t) => t.nfoPath.equals(nfoPath),
    );

    final stream = parsed.streamDetails;
    final episode = Episode(
      id: existing?.id,
      tvShowId: tvShow.id!,
      title: parsed.title,
      sortTitle: parsed.sortTitle,
      showTitle: parsed.showTitle,
      plot: parsed.plot,
      outline: parsed.outline,
      tagline: parsed.tagline,
      mpaa: parsed.mpaa,
      certification: parsed.certification,
      studio: parsed.studio,
      genres: parsed.genres,
      tags: parsed.tags,
      season: parsed.season,
      episodeNumber: parsed.episodeNumber,
      displaySeason: parsed.displaySeason,
      displayEpisode: parsed.displayEpisode,
      runtime: parsed.runtime,
      userrating: parsed.userrating,
      top250: parsed.top250,
      playcount: parsed.playcount,
      lastPlayed: parsed.lastPlayed,
      dateAdded: parsed.dateAdded,
      premiered: parsed.premiered,
      year: parsed.year,
      status: parsed.status,
      code: parsed.code,
      aired: parsed.aired,
      trailer: parsed.trailer,
      kodiId: parsed.kodiId,
      thumb: parsed.thumb,
      videoPath: _guessVideoPath(nfoPath),
      nfoPath: nfoPath,
      videoCodec: stream?.videoCodec,
      videoAspect: stream?.videoAspect,
      videoWidth: stream?.videoWidth,
      videoHeight: stream?.videoHeight,
      durationInSeconds: stream?.durationInSeconds,
      stereoMode: stream?.stereoMode,
      audioCodec: stream?.audioCodec,
      audioLanguage: stream?.audioLanguage,
      audioChannels: stream?.audioChannels,
      subtitleLanguage: stream?.subtitleLanguage,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final saved = existing == null
        ? await Episode.db.insertRow(session, episode)
        : await Episode.db.updateRow(session, episode);

    await _replaceRelated(
      session,
      mediaKind: MediaKind.episode,
      mediaId: saved.id!,
      ratings: parsed.ratings,
      artwork: _episodeArtworkWithThumb(parsed),
      externalIds: parsed.externalIds,
      credits: parsed.credits,
    );

    await _artworkImages.ensureDownloadedForMedia(
      session,
      mediaKind: MediaKind.episode,
      mediaId: saved.id!,
    );

    await _upsertSnapshot(
      session,
      mediaKind: MediaKind.episode,
      mediaId: saved.id!,
      filePath: nfoPath,
      originalXml: xml,
    );

    return ImportResult(
      mediaKind: MediaKind.episode,
      mediaId: saved.id!,
      nfoPath: nfoPath,
      title: saved.title,
      created: existing == null,
    );
  }

  /// Episode top-level `<thumb>` is stored on the episode row; also persist it
  /// as artwork so it can be downloaded like posters.
  List<ParsedArtwork> _episodeArtworkWithThumb(ParsedEpisodeNfo parsed) {
    final artwork = List<ParsedArtwork>.from(parsed.artwork);
    final thumb = parsed.thumb?.trim();
    if (thumb == null || thumb.isEmpty) return artwork;
    if (!thumb.startsWith('http://') && !thumb.startsWith('https://')) {
      return artwork;
    }
    if (artwork.any((a) => a.url.trim() == thumb)) return artwork;
    artwork.insert(
      0,
      ParsedArtwork(
        aspect: 'thumb',
        url: thumb,
        sortOrder: -1,
      ),
    );
    return artwork;
  }

  Future<TvShow> _resolveTvShowForEpisode(
    Session session,
    String nfoPath,
    ParsedEpisodeNfo parsed,
  ) async {
    // Prefer tvshow.nfo in parent or grandparent directory.
    final candidates = <String>[
      p.join(p.dirname(nfoPath), 'tvshow.nfo'),
      p.join(p.dirname(p.dirname(nfoPath)), 'tvshow.nfo'),
    ];

    for (final candidate in candidates) {
      final byPath = await TvShow.db.findFirstRow(
        session,
        where: (t) => t.nfoPath.equals(candidate),
      );
      if (byPath != null) return byPath;
    }

    if (parsed.showTitle != null && parsed.showTitle!.isNotEmpty) {
      final byTitle = await TvShow.db.findFirstRow(
        session,
        where: (t) => t.title.equals(parsed.showTitle!),
      );
      if (byTitle != null) return byTitle;
    }

    throw AppException(
      message:
          'Cannot import episode NFO: matching TV show not found. Import the show tvshow.nfo first.',
      details: nfoPath,
    );
  }

  String? _guessVideoPath(String nfoPath) {
    final base = p.withoutExtension(nfoPath);
    const extensions = ['.mkv', '.mp4', '.avi', '.m4v', '.ts', '.mov'];
    for (final ext in extensions) {
      final candidate = '$base$ext';
      if (File(candidate).existsSync()) {
        return candidate;
      }
    }
    return null;
  }

  Future<void> _replaceRelated(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required List<ParsedRating> ratings,
    required List<ParsedArtwork> artwork,
    required List<ParsedExternalId> externalIds,
    required List<ParsedCredit> credits,
  }) async {
    await Rating.db.deleteWhere(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    await _artworkImages.deleteLocalFiles(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
    );
    await Artwork.db.deleteWhere(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    await ExternalId.db.deleteWhere(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    await Credit.db.deleteWhere(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );

    for (final rating in ratings) {
      await Rating.db.insertRow(
        session,
        Rating(
          mediaKind: mediaKind,
          mediaId: mediaId,
          name: rating.name,
          value: rating.value,
          votes: rating.votes,
          max: rating.max,
          isDefault: rating.isDefault,
        ),
      );
    }

    for (final art in artwork) {
      await Artwork.db.insertRow(
        session,
        Artwork(
          mediaKind: mediaKind,
          mediaId: mediaId,
          aspect: art.aspect,
          type: art.type,
          season: art.season,
          url: art.url,
          preview: art.preview,
          dim: art.dim,
          colors: art.colors,
          spoof: art.spoof,
          cache: art.cache,
          sortOrder: art.sortOrder,
        ),
      );
    }

    for (final id in externalIds) {
      await ExternalId.db.insertRow(
        session,
        ExternalId(
          mediaKind: mediaKind,
          mediaId: mediaId,
          type: id.type,
          value: id.value,
          isDefault: id.isDefault,
        ),
      );
    }

    for (final credit in credits) {
      final person = await _upsertPerson(
        session,
        name: credit.name,
        thumb: credit.thumb,
      );
      await Credit.db.insertRow(
        session,
        Credit(
          personId: person.id!,
          mediaKind: mediaKind,
          mediaId: mediaId,
          role: _mapRole(credit.roleType),
          character: credit.character,
          sortOrder: credit.sortOrder,
          thumb: credit.thumb,
        ),
      );
    }
  }

  CreditRole _mapRole(String roleType) {
    switch (roleType) {
      case 'director':
        return CreditRole.director;
      case 'writer':
        return CreditRole.writer;
      case 'producer':
        return CreditRole.producer;
      default:
        return CreditRole.actor;
    }
  }

  Future<Person> _upsertPerson(
    Session session, {
    required String name,
    String? thumb,
  }) async {
    final existing = await Person.db.findFirstRow(
      session,
      where: (t) => t.name.equals(name),
    );
    final now = DateTime.now().toUtc();
    late Person person;
    if (existing != null) {
      if (thumb != null && thumb.isNotEmpty && existing.thumb != thumb) {
        existing.thumb = thumb;
        existing.updatedAt = now;
        person = await Person.db.updateRow(session, existing);
      } else {
        person = existing;
      }
    } else {
      person = await Person.db.insertRow(
        session,
        Person(
          name: name,
          thumb: thumb,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    if (thumb != null && thumb.trim().isNotEmpty) {
      return _personImages.ensureDownloaded(session, person);
    }
    return person;
  }

  Future<void> _upsertSnapshot(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required String filePath,
    required String originalXml,
  }) async {
    final existing = await NfoSnapshot.db.findFirstRow(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    final now = DateTime.now().toUtc();
    if (existing == null) {
      await NfoSnapshot.db.insertRow(
        session,
        NfoSnapshot(
          mediaKind: mediaKind,
          mediaId: mediaId,
          filePath: filePath,
          originalXml: originalXml,
          importedAt: now,
        ),
      );
      return;
    }

    existing.filePath = filePath;
    existing.originalXml = originalXml;
    existing.importedAt = now;
    await NfoSnapshot.db.updateRow(session, existing);
  }

  Future<ImportResult> _importMovie(
    Session session,
    String nfoPath,
    String xml,
  ) async {
    final parsed = _nfoParser.parseMovie(xml);
    final now = DateTime.now().toUtc();

    final existing = await Movie.db.findFirstRow(
      session,
      where: (t) => t.nfoPath.equals(nfoPath),
    );

    final stream = parsed.streamDetails;
    final movie = Movie(
      id: existing?.id,
      title: parsed.title,
      sortTitle: parsed.sortTitle,
      originalTitle: parsed.originalTitle,
      plot: parsed.plot,
      outline: parsed.outline,
      tagline: parsed.tagline,
      mpaa: parsed.mpaa,
      certification: parsed.certification,
      studio: parsed.studio,
      genres: parsed.genres,
      countries: parsed.countries,
      tags: parsed.tags,
      setName: parsed.setName,
      setOverview: parsed.setOverview,
      setTmdbId: parsed.setTmdbId,
      premiered: parsed.premiered,
      year: parsed.year,
      status: parsed.status,
      runtime: parsed.runtime,
      userrating: parsed.userrating,
      top250: parsed.top250,
      playcount: parsed.playcount,
      lastPlayed: parsed.lastPlayed,
      dateAdded: parsed.dateAdded,
      trailer: parsed.trailer,
      code: parsed.code,
      aired: parsed.aired,
      kodiId: parsed.kodiId,
      nfoPath: nfoPath,
      directoryPath: p.dirname(nfoPath),
      videoPath: _guessVideoPath(nfoPath),
      videoCodec: stream?.videoCodec,
      videoAspect: stream?.videoAspect,
      videoWidth: stream?.videoWidth,
      videoHeight: stream?.videoHeight,
      durationInSeconds: stream?.durationInSeconds,
      stereoMode: stream?.stereoMode,
      audioCodec: stream?.audioCodec,
      audioLanguage: stream?.audioLanguage,
      audioChannels: stream?.audioChannels,
      subtitleLanguage: stream?.subtitleLanguage,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final saved = existing == null
        ? await Movie.db.insertRow(session, movie)
        : await Movie.db.updateRow(session, movie);

    await _replaceRelated(
      session,
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
      ratings: parsed.ratings,
      artwork: parsed.artwork,
      externalIds: parsed.externalIds,
      credits: parsed.credits,
    );

    await _artworkImages.ensureDownloadedForMedia(
      session,
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
    );

    await _upsertSnapshot(
      session,
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
      filePath: nfoPath,
      originalXml: xml,
    );

    return ImportResult(
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
      nfoPath: nfoPath,
      title: saved.title,
      created: existing == null,
    );
  }

  Future<ImportResult> _importMusicVideo(
    Session session,
    String nfoPath,
    String xml,
  ) async {
    final parsed = _nfoParser.parseMusicVideo(xml);
    final now = DateTime.now().toUtc();

    final existing = await MusicVideo.db.findFirstRow(
      session,
      where: (t) => t.nfoPath.equals(nfoPath),
    );

    final stream = parsed.streamDetails;
    final musicVideo = MusicVideo(
      id: existing?.id,
      title: parsed.title,
      sortTitle: parsed.sortTitle,
      artists: parsed.artists.isEmpty ? null : parsed.artists,
      album: parsed.album,
      track: parsed.track,
      plot: parsed.plot,
      outline: parsed.outline,
      tagline: parsed.tagline,
      mpaa: parsed.mpaa,
      certification: parsed.certification,
      genres: parsed.genres.isEmpty ? null : parsed.genres,
      tags: parsed.tags.isEmpty ? null : parsed.tags,
      premiered: parsed.premiered,
      year: parsed.year,
      status: parsed.status,
      runtime: parsed.runtime,
      userrating: parsed.userrating,
      top250: parsed.top250,
      playcount: parsed.playcount,
      lastPlayed: parsed.lastPlayed,
      dateAdded: parsed.dateAdded,
      trailer: parsed.trailer,
      code: parsed.code,
      aired: parsed.aired,
      kodiId: parsed.kodiId,
      nfoPath: nfoPath,
      directoryPath: p.dirname(nfoPath),
      videoPath: _guessVideoPath(nfoPath),
      videoCodec: stream?.videoCodec,
      videoAspect: stream?.videoAspect,
      videoWidth: stream?.videoWidth,
      videoHeight: stream?.videoHeight,
      durationInSeconds: stream?.durationInSeconds,
      stereoMode: stream?.stereoMode,
      audioCodec: stream?.audioCodec,
      audioLanguage: stream?.audioLanguage,
      audioChannels: stream?.audioChannels,
      subtitleLanguage: stream?.subtitleLanguage,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final saved = existing == null
        ? await MusicVideo.db.insertRow(session, musicVideo)
        : await MusicVideo.db.updateRow(session, musicVideo);

    await _replaceRelated(
      session,
      mediaKind: MediaKind.musicVideo,
      mediaId: saved.id!,
      ratings: parsed.ratings,
      artwork: parsed.artwork,
      externalIds: parsed.externalIds,
      credits: parsed.credits,
    );

    await _artworkImages.ensureDownloadedForMedia(
      session,
      mediaKind: MediaKind.musicVideo,
      mediaId: saved.id!,
    );

    await _upsertSnapshot(
      session,
      mediaKind: MediaKind.musicVideo,
      mediaId: saved.id!,
      filePath: nfoPath,
      originalXml: xml,
    );

    return ImportResult(
      mediaKind: MediaKind.musicVideo,
      mediaId: saved.id!,
      nfoPath: nfoPath,
      title: saved.title,
      created: existing == null,
    );
  }

  Future<ImportResult> _importAlbum(
    Session session,
    String nfoPath,
    String xml,
  ) async {
    final parsed = _nfoParser.parseAlbum(xml);
    final now = DateTime.now().toUtc();

    final existing = await Album.db.findFirstRow(
      session,
      where: (t) => t.nfoPath.equals(nfoPath),
    );

    final album = Album(
      id: existing?.id,
      title: parsed.title,
      genres: parsed.genres.isEmpty ? null : parsed.genres,
      styles: parsed.styles.isEmpty ? null : parsed.styles,
      moods: parsed.moods.isEmpty ? null : parsed.moods,
      themes: parsed.themes.isEmpty ? null : parsed.themes,
      compilation: parsed.compilation,
      boxset: parsed.boxset,
      review: parsed.review,
      albumType: parsed.albumType,
      releaseDate: parsed.releaseDate,
      label: parsed.label,
      rating: parsed.rating,
      ratingMax: parsed.ratingMax,
      userrating: parsed.userrating,
      userratingMax: parsed.userratingMax,
      votes: parsed.votes,
      year: parsed.year,
      musicBrainzAlbumId: parsed.musicBrainzAlbumId,
      nfoPath: nfoPath,
      directoryPath: p.dirname(nfoPath),
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final saved = existing == null
        ? await Album.db.insertRow(session, album)
        : await Album.db.updateRow(session, album);

    await replaceExternalIds(
      session,
      mediaKind: MediaKind.album,
      mediaId: saved.id!,
      externalIds: [
        for (final id in parsed.externalIds)
          ExternalId(
            mediaKind: MediaKind.album,
            mediaId: saved.id!,
            type: id.type,
            value: id.value,
            isDefault: id.isDefault,
          ),
      ],
    );
    await replaceArtwork(
      session,
      mediaKind: MediaKind.album,
      mediaId: saved.id!,
      artwork: [
        for (final art in parsed.artwork)
          Artwork(
            mediaKind: MediaKind.album,
            mediaId: saved.id!,
            aspect: art.aspect,
            type: art.type,
            season: art.season,
            url: art.url,
            preview: art.preview,
            dim: art.dim,
            colors: art.colors,
            spoof: art.spoof,
            cache: art.cache,
            sortOrder: art.sortOrder,
          ),
      ],
    );
    await replaceAlbumArtistCredits(
      session,
      albumId: saved.id!,
      drafts: [
        for (final credit in parsed.artistCredits)
          AlbumArtistCreditDraft(
            artistName: credit.artistName,
            musicBrainzArtistId: credit.musicBrainzArtistId,
            sortOrder: credit.sortOrder,
          ),
      ],
    );

    await _artworkImages.ensureDownloadedForMedia(
      session,
      mediaKind: MediaKind.album,
      mediaId: saved.id!,
    );

    await _upsertSnapshot(
      session,
      mediaKind: MediaKind.album,
      mediaId: saved.id!,
      filePath: nfoPath,
      originalXml: xml,
    );

    return ImportResult(
      mediaKind: MediaKind.album,
      mediaId: saved.id!,
      nfoPath: nfoPath,
      title: saved.title,
      created: existing == null,
    );
  }

  Future<ImportResult> _importArtist(
    Session session,
    String nfoPath,
    String xml,
  ) async {
    final parsed = _nfoParser.parseArtist(xml);
    final now = DateTime.now().toUtc();

    final existing = await Artist.db.findFirstRow(
      session,
      where: (t) => t.nfoPath.equals(nfoPath),
    );

    final artist = Artist(
      id: existing?.id,
      name: parsed.name,
      sortName: parsed.sortName,
      artistType: parsed.artistType,
      gender: parsed.gender,
      disambiguation: parsed.disambiguation,
      genres: parsed.genres.isEmpty ? null : parsed.genres,
      styles: parsed.styles.isEmpty ? null : parsed.styles,
      moods: parsed.moods.isEmpty ? null : parsed.moods,
      yearsActive: parsed.yearsActive.isEmpty ? null : parsed.yearsActive,
      born: parsed.born,
      formed: parsed.formed,
      biography: parsed.biography,
      died: parsed.died,
      disbanded: parsed.disbanded,
      musicBrainzArtistId: parsed.musicBrainzArtistId,
      nfoPath: nfoPath,
      directoryPath: p.dirname(nfoPath),
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final saved = existing == null
        ? await Artist.db.insertRow(session, artist)
        : await Artist.db.updateRow(session, artist);

    await replaceExternalIds(
      session,
      mediaKind: MediaKind.artist,
      mediaId: saved.id!,
      externalIds: [
        for (final id in parsed.externalIds)
          ExternalId(
            mediaKind: MediaKind.artist,
            mediaId: saved.id!,
            type: id.type,
            value: id.value,
            isDefault: id.isDefault,
          ),
      ],
    );
    await replaceArtwork(
      session,
      mediaKind: MediaKind.artist,
      mediaId: saved.id!,
      artwork: [
        for (final art in parsed.artwork)
          Artwork(
            mediaKind: MediaKind.artist,
            mediaId: saved.id!,
            aspect: art.aspect,
            type: art.type,
            season: art.season,
            url: art.url,
            preview: art.preview,
            dim: art.dim,
            colors: art.colors,
            spoof: art.spoof,
            cache: art.cache,
            sortOrder: art.sortOrder,
          ),
      ],
    );

    await _artworkImages.ensureDownloadedForMedia(
      session,
      mediaKind: MediaKind.artist,
      mediaId: saved.id!,
    );

    await _upsertSnapshot(
      session,
      mediaKind: MediaKind.artist,
      mediaId: saved.id!,
      filePath: nfoPath,
      originalXml: xml,
    );

    return ImportResult(
      mediaKind: MediaKind.artist,
      mediaId: saved.id!,
      nfoPath: nfoPath,
      title: saved.name,
      created: existing == null,
    );
  }

  Future<List<TvShow>> listTvShows(Session session) {
    return TvShow.db.find(
      session,
      orderBy: (t) => t.title,
    );
  }

  Future<List<Movie>> listMovies(Session session) {
    return Movie.db.find(
      session,
      orderBy: (t) => t.title,
    );
  }

  Future<List<MusicVideo>> listMusicVideos(Session session) {
    return MusicVideo.db.find(
      session,
      orderBy: (t) => t.title,
    );
  }

  Future<List<Album>> listAlbums(Session session) {
    return Album.db.find(
      session,
      orderBy: (t) => t.title,
    );
  }

  Future<List<Artist>> listArtists(Session session) {
    return Artist.db.find(
      session,
      orderBy: (t) => t.name,
    );
  }

  /// Create an empty TV show for manual metadata entry (no NFO/TVDB required).
  Future<TvShow> createBlankTvShow(Session session, {String? title}) async {
    final now = DateTime.now().toUtc();
    final name = _blankTitle(title, 'New TV Show');
    final dir = _uniqueMediaDir('TV Shows', name, now);
    return TvShow.db.insertRow(
      session,
      TvShow(
        title: name,
        showTitle: name,
        nfoPath: p.join(dir, 'tvshow.nfo'),
        directoryPath: dir,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Create an empty episode under an existing show for manual metadata entry.
  Future<Episode> createBlankEpisode(
    Session session, {
    required int tvShowId,
    String? title,
    int? season,
    int? episodeNumber,
  }) async {
    final show = await TvShow.db.findById(session, tvShowId);
    if (show == null) {
      throw AppException(message: 'TV show not found', details: '$tvShowId');
    }

    final existing = await listEpisodes(session, tvShowId);
    final resolvedSeason =
        season ?? (existing.isEmpty ? 1 : existing.last.season);
    if (resolvedSeason < 0) {
      throw AppException(message: 'Season must be 0 or greater');
    }

    final resolvedEpisode = episodeNumber ??
        _nextEpisodeNumber(existing, resolvedSeason);
    if (resolvedEpisode < 0) {
      throw AppException(message: 'Episode number must be 0 or greater');
    }

    final clash = existing.any(
      (e) => e.season == resolvedSeason && e.episodeNumber == resolvedEpisode,
    );
    if (clash) {
      throw AppException(
        message:
            'Episode S${resolvedSeason.toString().padLeft(2, '0')}'
            'E${resolvedEpisode.toString().padLeft(2, '0')} already exists',
      );
    }

    final now = DateTime.now().toUtc();
    final epTitle = _blankTitle(
      title,
      'Episode $resolvedEpisode',
    );
    final showTitle = show.showTitle?.trim().isNotEmpty == true
        ? show.showTitle!
        : show.title;
    final safeShow = showTitle
        .replaceAll(RegExp(r'[<>:"/\\|?*]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    final showDir = show.directoryPath ??
        (show.nfoPath != null ? p.dirname(show.nfoPath!) : null) ??
        _uniqueMediaDir('TV Shows', showTitle, now);
    final seasonDir = p.join(
      showDir,
      'Season ${resolvedSeason.toString().padLeft(2, '0')}',
    );
    final nfoName =
        '${safeShow.isEmpty ? 'Show' : safeShow} - '
        'S${resolvedSeason.toString().padLeft(2, '0')}'
        'E${resolvedEpisode.toString().padLeft(2, '0')}.nfo';

    final saved = await Episode.db.insertRow(
      session,
      Episode(
        tvShowId: tvShowId,
        title: epTitle,
        showTitle: showTitle,
        season: resolvedSeason,
        episodeNumber: resolvedEpisode,
        nfoPath: p.join(seasonDir, nfoName),
        createdAt: now,
        updatedAt: now,
      ),
    );

    final seasons = <int>{
      ...existing.map((e) => e.season),
      resolvedSeason,
    };
    show.seasonCount = seasons.length;
    show.episodeCount = existing.length + 1;
    show.updatedAt = now;
    await TvShow.db.updateRow(session, show);

    return saved;
  }

  int _nextEpisodeNumber(List<Episode> episodes, int season) {
    final inSeason = episodes.where((e) => e.season == season);
    if (inSeason.isEmpty) return 1;
    return inSeason.map((e) => e.episodeNumber).reduce((a, b) => a > b ? a : b) +
        1;
  }

  Future<Movie> createBlankMovie(Session session, {String? title}) async {
    final now = DateTime.now().toUtc();
    final name = _blankTitle(title, 'New Movie');
    final dir = _uniqueMediaDir('Movies', name, now);
    return Movie.db.insertRow(
      session,
      Movie(
        title: name,
        nfoPath: p.join(dir, 'movie.nfo'),
        directoryPath: dir,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<MusicVideo> createBlankMusicVideo(
    Session session, {
    String? title,
  }) async {
    final now = DateTime.now().toUtc();
    final name = _blankTitle(title, 'New Music Video');
    final dir = _uniqueMediaDir('Music Videos', name, now);
    return MusicVideo.db.insertRow(
      session,
      MusicVideo(
        title: name,
        nfoPath: p.join(dir, 'musicvideo.nfo'),
        directoryPath: dir,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<Album> createBlankAlbum(Session session, {String? title}) async {
    final now = DateTime.now().toUtc();
    final name = _blankTitle(title, 'New Album');
    final dir = _uniqueMediaDir('Music', name, now);
    return Album.db.insertRow(
      session,
      Album(
        title: name,
        nfoPath: p.join(dir, 'album.nfo'),
        directoryPath: dir,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<Artist> createBlankArtist(Session session, {String? name}) async {
    final now = DateTime.now().toUtc();
    final resolved = _blankTitle(name, 'New Artist');
    final dir = _uniqueMediaDir('Music', resolved, now);
    return Artist.db.insertRow(
      session,
      Artist(
        name: resolved,
        nfoPath: p.join(dir, 'artist.nfo'),
        directoryPath: dir,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  String _blankTitle(String? value, String fallback) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? fallback : trimmed;
  }

  String _uniqueMediaDir(String libraryFolder, String title, DateTime now) {
    final safe = title
        .replaceAll(RegExp(r'[<>:"/\\|?*]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    final base = safe.isEmpty ? 'Untitled' : safe;
    return p.join(
      LibraryPathService.dockerMediaMount,
      libraryFolder,
      '$base (${now.millisecondsSinceEpoch})',
    );
  }

  Future<Set<int>> movieIdsWithLocalPoster(Session session) {
    return _artworkImages.mediaIdsWithLocalPoster(
      session,
      mediaKind: MediaKind.movie,
    );
  }

  Future<Set<int>> musicVideoIdsWithLocalPoster(Session session) {
    return _artworkImages.mediaIdsWithLocalPoster(
      session,
      mediaKind: MediaKind.musicVideo,
    );
  }

  Future<ByteData?> getMusicVideoPosterImage(Session session, int musicVideoId) {
    return _artworkImages.readPosterBytes(
      session,
      mediaKind: MediaKind.musicVideo,
      mediaId: musicVideoId,
    );
  }

  Future<Set<int>> albumIdsWithLocalPoster(Session session) {
    return _artworkImages.mediaIdsWithLocalPoster(
      session,
      mediaKind: MediaKind.album,
    );
  }

  Future<ByteData?> getAlbumPosterImage(Session session, int albumId) {
    return _artworkImages.readPosterBytes(
      session,
      mediaKind: MediaKind.album,
      mediaId: albumId,
    );
  }

  Future<Set<int>> artistIdsWithLocalPoster(Session session) {
    return _artworkImages.mediaIdsWithLocalPoster(
      session,
      mediaKind: MediaKind.artist,
    );
  }

  Future<ByteData?> getArtistPosterImage(Session session, int artistId) {
    return _artworkImages.readPosterBytes(
      session,
      mediaKind: MediaKind.artist,
      mediaId: artistId,
    );
  }

  Future<ByteData?> getMoviePosterImage(Session session, int movieId) {
    return _artworkImages.readPosterBytes(
      session,
      mediaKind: MediaKind.movie,
      mediaId: movieId,
    );
  }

  Future<ByteData?> getArtworkImage(Session session, int artworkId) {
    return _artworkImages.readImageBytesById(session, artworkId);
  }

  Future<Set<int>> tvShowIdsWithLocalPoster(Session session) {
    return _artworkImages.mediaIdsWithLocalPoster(
      session,
      mediaKind: MediaKind.tvShow,
    );
  }

  Future<ByteData?> getTvShowPosterImage(Session session, int tvShowId) {
    return _artworkImages.readPosterBytes(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: tvShowId,
      season: null,
    );
  }

  Future<ByteData?> getSeasonPosterImage(
    Session session,
    int tvShowId,
    int season,
  ) {
    return _artworkImages.readPosterBytes(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: tvShowId,
      season: season,
    );
  }

  Future<List<int>> listSeasonNumbersWithPoster(
    Session session,
    int tvShowId,
  ) async {
    final seasons =
        await _artworkImages.seasonsWithLocalPoster(session, tvShowId);
    return seasons.toList()..sort();
  }

  /// Set/replace display image from URL for movie, show, episode, or season.
  Future<void> setMediaImageFromUrl(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required String url,
    int? season,
  }) async {
    await _requireMedia(session, mediaKind, mediaId);
    final artwork = await _artworkImages.setImageFromUrl(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      url: url,
      season: season,
    );
    if (mediaKind == MediaKind.episode) {
      await _syncEpisodeThumb(session, mediaId, artwork.url);
    }
  }

  /// Upload a replacement display image for movie, show, episode, or season.
  Future<void> uploadMediaImage(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required List<int> bytes,
    String? contentType,
    String? fileName,
    int? season,
  }) async {
    await _requireMedia(session, mediaKind, mediaId);
    final artwork = await _artworkImages.saveUploadedImage(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      bytes: bytes,
      contentType: contentType,
      fileName: fileName,
      season: season,
    );
    if (mediaKind == MediaKind.episode) {
      await _syncEpisodeThumb(session, mediaId, artwork.url);
    }
  }

  Future<void> _requireMedia(
    Session session,
    MediaKind mediaKind,
    int mediaId,
  ) async {
    switch (mediaKind) {
      case MediaKind.movie:
        if (await Movie.db.findById(session, mediaId) == null) {
          throw AppException(message: 'Movie not found', details: '$mediaId');
        }
      case MediaKind.tvShow:
        if (await TvShow.db.findById(session, mediaId) == null) {
          throw AppException(message: 'TV show not found', details: '$mediaId');
        }
      case MediaKind.episode:
        if (await Episode.db.findById(session, mediaId) == null) {
          throw AppException(message: 'Episode not found', details: '$mediaId');
        }
      case MediaKind.musicVideo:
        if (await MusicVideo.db.findById(session, mediaId) == null) {
          throw AppException(
            message: 'Music video not found',
            details: '$mediaId',
          );
        }
      case MediaKind.album:
        if (await Album.db.findById(session, mediaId) == null) {
          throw AppException(message: 'Album not found', details: '$mediaId');
        }
      case MediaKind.artist:
        if (await Artist.db.findById(session, mediaId) == null) {
          throw AppException(message: 'Artist not found', details: '$mediaId');
        }
    }
  }

  Future<void> _syncEpisodeThumb(
    Session session,
    int episodeId,
    String url,
  ) async {
    final episode = await Episode.db.findById(session, episodeId);
    if (episode == null) return;
    episode.thumb = url;
    episode.updatedAt = DateTime.now().toUtc();
    await Episode.db.updateRow(session, episode);
  }

  Future<List<Episode>> listEpisodes(Session session, int tvShowId) {
    return Episode.db.find(
      session,
      where: (t) => t.tvShowId.equals(tvShowId),
      orderByList: (t) => [
        Order(column: t.season),
        Order(column: t.episodeNumber),
      ],
    );
  }

  Future<Set<int>> episodeIdsWithLocalImage(
    Session session,
    int tvShowId,
  ) async {
    final episodes = await listEpisodes(session, tvShowId);
    final withImage = await _artworkImages.mediaIdsWithLocalPoster(
      session,
      mediaKind: MediaKind.episode,
    );
    return {
      for (final episode in episodes)
        if (episode.id != null && withImage.contains(episode.id)) episode.id!,
    };
  }

  Future<ByteData?> getEpisodeImage(Session session, int episodeId) {
    return _artworkImages.readPosterBytes(
      session,
      mediaKind: MediaKind.episode,
      mediaId: episodeId,
    );
  }

  Future<TvShowDetail> getTvShowDetail(Session session, int tvShowId) async {
    final tvShow = await TvShow.db.findById(session, tvShowId);
    if (tvShow == null) {
      throw AppException(message: 'TV show not found', details: '$tvShowId');
    }

    final ratings = await Rating.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.tvShow) & t.mediaId.equals(tvShowId),
    );
    final artwork = await Artwork.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.tvShow) & t.mediaId.equals(tvShowId),
      orderBy: (t) => t.sortOrder,
    );
    final externalIds = await ExternalId.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.tvShow) & t.mediaId.equals(tvShowId),
    );
    final namedSeasons = await NamedSeason.db.find(
      session,
      where: (t) => t.tvShowId.equals(tvShowId),
      orderBy: (t) => t.number,
    );
    final credits = await _loadCredits(session, MediaKind.tvShow, tvShowId);
    final snapshot = await NfoSnapshot.db.findFirstRow(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.tvShow) & t.mediaId.equals(tvShowId),
    );

    return TvShowDetail(
      tvShow: tvShow,
      ratings: ratings,
      artwork: artwork,
      externalIds: externalIds,
      namedSeasons: namedSeasons,
      credits: credits,
      nfoSnapshot: snapshot,
    );
  }

  Future<EpisodeDetail> getEpisodeDetail(Session session, int episodeId) async {
    final episode = await Episode.db.findById(session, episodeId);
    if (episode == null) {
      throw AppException(message: 'Episode not found', details: '$episodeId');
    }

    final ratings = await Rating.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.episode) & t.mediaId.equals(episodeId),
    );
    final artwork = await Artwork.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.episode) & t.mediaId.equals(episodeId),
      orderBy: (t) => t.sortOrder,
    );
    final externalIds = await ExternalId.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.episode) & t.mediaId.equals(episodeId),
    );
    final credits = await _loadCredits(session, MediaKind.episode, episodeId);
    final snapshot = await NfoSnapshot.db.findFirstRow(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.episode) & t.mediaId.equals(episodeId),
    );
    final subtitleTracks = await SubtitleTrack.db.find(
      session,
      where: (t) => t.episodeId.equals(episodeId),
    );

    return EpisodeDetail(
      episode: episode,
      ratings: ratings,
      artwork: artwork,
      externalIds: externalIds,
      credits: credits,
      nfoSnapshot: snapshot,
      subtitleTracks: subtitleTracks,
    );
  }

  Future<List<CreditWithPerson>> _loadCredits(
    Session session,
    MediaKind mediaKind,
    int mediaId,
  ) async {
    final credits = await Credit.db.find(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
      orderBy: (t) => t.sortOrder,
    );

    final result = <CreditWithPerson>[];
    for (final credit in credits) {
      final person = await Person.db.findById(session, credit.personId);
      if (person == null) continue;
      result.add(CreditWithPerson(credit: credit, person: person));
    }
    return result;
  }

  Future<TvShow> updateTvShow(Session session, TvShow tvShow) async {
    tvShow.updatedAt = DateTime.now().toUtc();
    return TvShow.db.updateRow(session, tvShow);
  }

  Future<Episode> updateEpisode(Session session, Episode episode) async {
    episode.updatedAt = DateTime.now().toUtc();
    return Episode.db.updateRow(session, episode);
  }

  Future<MovieDetail> getMovieDetail(Session session, int movieId) async {
    final movie = await Movie.db.findById(session, movieId);
    if (movie == null) {
      throw AppException(message: 'Movie not found', details: '$movieId');
    }

    final ratings = await Rating.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.movie) & t.mediaId.equals(movieId),
    );
    final artwork = await Artwork.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.movie) & t.mediaId.equals(movieId),
      orderBy: (t) => t.sortOrder,
    );
    final externalIds = await ExternalId.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.movie) & t.mediaId.equals(movieId),
    );
    final credits = await _loadCredits(session, MediaKind.movie, movieId);
    final snapshot = await NfoSnapshot.db.findFirstRow(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.movie) & t.mediaId.equals(movieId),
    );
    final subtitleTracks = await SubtitleTrack.db.find(
      session,
      where: (t) => t.movieId.equals(movieId),
    );

    return MovieDetail(
      movie: movie,
      ratings: ratings,
      artwork: artwork,
      externalIds: externalIds,
      credits: credits,
      nfoSnapshot: snapshot,
      subtitleTracks: subtitleTracks,
    );
  }

  Future<Movie> updateMovie(Session session, Movie movie) async {
    movie.updatedAt = DateTime.now().toUtc();
    return Movie.db.updateRow(session, movie);
  }

  Future<MusicVideoDetail> getMusicVideoDetail(
    Session session,
    int musicVideoId,
  ) async {
    final musicVideo = await MusicVideo.db.findById(session, musicVideoId);
    if (musicVideo == null) {
      throw AppException(
        message: 'Music video not found',
        details: '$musicVideoId',
      );
    }

    final ratings = await Rating.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.musicVideo) &
          t.mediaId.equals(musicVideoId),
    );
    final artwork = await Artwork.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.musicVideo) &
          t.mediaId.equals(musicVideoId),
      orderBy: (t) => t.sortOrder,
    );
    final externalIds = await ExternalId.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.musicVideo) &
          t.mediaId.equals(musicVideoId),
    );
    final credits =
        await _loadCredits(session, MediaKind.musicVideo, musicVideoId);
    final snapshot = await NfoSnapshot.db.findFirstRow(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.musicVideo) &
          t.mediaId.equals(musicVideoId),
    );

    return MusicVideoDetail(
      musicVideo: musicVideo,
      ratings: ratings,
      artwork: artwork,
      externalIds: externalIds,
      credits: credits,
      nfoSnapshot: snapshot,
    );
  }

  Future<MusicVideo> updateMusicVideo(
    Session session,
    MusicVideo musicVideo,
  ) async {
    musicVideo.updatedAt = DateTime.now().toUtc();
    return MusicVideo.db.updateRow(session, musicVideo);
  }

  Future<AlbumDetail> getAlbumDetail(Session session, int albumId) async {
    final album = await Album.db.findById(session, albumId);
    if (album == null) {
      throw AppException(message: 'Album not found', details: '$albumId');
    }

    final artistCredits = await AlbumArtistCredit.db.find(
      session,
      where: (t) => t.albumId.equals(albumId),
      orderBy: (t) => t.sortOrder,
    );
    final artwork = await Artwork.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.album) & t.mediaId.equals(albumId),
      orderBy: (t) => t.sortOrder,
    );
    final externalIds = await ExternalId.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.album) & t.mediaId.equals(albumId),
    );
    final snapshot = await NfoSnapshot.db.findFirstRow(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.album) & t.mediaId.equals(albumId),
    );

    return AlbumDetail(
      album: album,
      artistCredits: artistCredits,
      artwork: artwork,
      externalIds: externalIds,
      nfoSnapshot: snapshot,
    );
  }

  Future<Album> updateAlbum(Session session, Album album) async {
    album.updatedAt = DateTime.now().toUtc();
    return Album.db.updateRow(session, album);
  }

  Future<ArtistDetail> getArtistDetail(Session session, int artistId) async {
    final artist = await Artist.db.findById(session, artistId);
    if (artist == null) {
      throw AppException(message: 'Artist not found', details: '$artistId');
    }

    final artwork = await Artwork.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.artist) & t.mediaId.equals(artistId),
      orderBy: (t) => t.sortOrder,
    );
    final externalIds = await ExternalId.db.find(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.artist) & t.mediaId.equals(artistId),
    );
    final snapshot = await NfoSnapshot.db.findFirstRow(
      session,
      where: (t) =>
          t.mediaKind.equals(MediaKind.artist) & t.mediaId.equals(artistId),
    );

    return ArtistDetail(
      artist: artist,
      artwork: artwork,
      externalIds: externalIds,
      nfoSnapshot: snapshot,
    );
  }

  Future<Artist> updateArtist(Session session, Artist artist) async {
    artist.updatedAt = DateTime.now().toUtc();
    return Artist.db.updateRow(session, artist);
  }

  Future<void> replaceAlbumArtistCredits(
    Session session, {
    required int albumId,
    required List<AlbumArtistCreditDraft> drafts,
  }) async {
    await _requireMedia(session, MediaKind.album, albumId);
    await AlbumArtistCredit.db.deleteWhere(
      session,
      where: (t) => t.albumId.equals(albumId),
    );
    var order = 0;
    for (final draft in drafts) {
      final name = draft.artistName.trim();
      if (name.isEmpty) continue;
      await AlbumArtistCredit.db.insertRow(
        session,
        AlbumArtistCredit(
          albumId: albumId,
          artistName: name,
          musicBrainzArtistId:
              draft.musicBrainzArtistId?.trim().isEmpty == true
                  ? null
                  : draft.musicBrainzArtistId?.trim(),
          sortOrder: order,
        ),
      );
      order++;
    }
  }

  Future<void> replaceRatings(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required List<Rating> ratings,
  }) async {
    await _requireMedia(session, mediaKind, mediaId);
    await Rating.db.deleteWhere(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    for (final rating in ratings) {
      await Rating.db.insertRow(
        session,
        Rating(
          mediaKind: mediaKind,
          mediaId: mediaId,
          name: rating.name.trim().isEmpty ? 'default' : rating.name.trim(),
          value: rating.value,
          votes: rating.votes,
          max: rating.max,
          isDefault: rating.isDefault,
        ),
      );
    }
  }

  Future<void> replaceExternalIds(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required List<ExternalId> externalIds,
  }) async {
    await _requireMedia(session, mediaKind, mediaId);
    await ExternalId.db.deleteWhere(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    for (final id in externalIds) {
      final type = id.type.trim();
      final value = id.value.trim();
      if (type.isEmpty || value.isEmpty) continue;
      await ExternalId.db.insertRow(
        session,
        ExternalId(
          mediaKind: mediaKind,
          mediaId: mediaId,
          type: type,
          value: value,
          isDefault: id.isDefault,
        ),
      );
    }
  }

  Future<void> replaceNamedSeasons(
    Session session, {
    required int tvShowId,
    required List<NamedSeason> seasons,
  }) async {
    await _requireMedia(session, MediaKind.tvShow, tvShowId);
    await NamedSeason.db.deleteWhere(
      session,
      where: (t) => t.tvShowId.equals(tvShowId),
    );
    for (final season in seasons) {
      final name = season.name.trim();
      if (name.isEmpty) continue;
      await NamedSeason.db.insertRow(
        session,
        NamedSeason(
          tvShowId: tvShowId,
          number: season.number,
          name: name,
        ),
      );
    }
  }

  Future<void> replaceCredits(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required List<CreditDraft> drafts,
  }) async {
    await _requireMedia(session, mediaKind, mediaId);
    await Credit.db.deleteWhere(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    var order = 0;
    for (final draft in drafts) {
      Person? person;
      if (draft.personId != null) {
        person = await Person.db.findById(session, draft.personId!);
      }
      if (person == null) {
        final name = draft.personName.trim();
        if (name.isEmpty) continue;
        person = await _upsertPerson(session, name: name);
      }
      await Credit.db.insertRow(
        session,
        Credit(
          personId: person.id!,
          mediaKind: mediaKind,
          mediaId: mediaId,
          role: draft.role,
          character: draft.character?.trim().isEmpty == true
              ? null
              : draft.character?.trim(),
          sortOrder: order,
          thumb: person.thumb,
        ),
      );
      order++;
    }
  }

  Future<void> replaceArtwork(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required List<Artwork> artwork,
  }) async {
    await _requireMedia(session, mediaKind, mediaId);
    final existing = await Artwork.db.find(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    final existingById = {
      for (final art in existing)
        if (art.id != null) art.id!: art,
    };

    final keptIds = <int>{};
    final saved = <Artwork>[];
    var order = 0;
    for (final art in artwork) {
      final url = art.url.trim();
      if (url.isEmpty) continue;
      final prior = art.id != null ? existingById[art.id!] : null;
      final row = Artwork(
        id: prior?.id,
        mediaKind: mediaKind,
        mediaId: mediaId,
        aspect: art.aspect.trim().isEmpty ? 'poster' : art.aspect.trim(),
        type: art.type,
        season: art.season,
        url: url,
        preview: art.preview,
        dim: art.dim,
        colors: art.colors,
        spoof: art.spoof,
        cache: art.cache,
        localImagePath:
            prior != null && prior.url.trim() == url ? prior.localImagePath : null,
        imageContentType: prior != null && prior.url.trim() == url
            ? prior.imageContentType
            : null,
        sortOrder: art.sortOrder != 0 ? art.sortOrder : order,
      );
      final persisted = prior == null
          ? await Artwork.db.insertRow(session, row)
          : await Artwork.db.updateRow(session, row);
      if (persisted.id != null) keptIds.add(persisted.id!);
      saved.add(persisted);
      order++;
    }

    for (final art in existing) {
      if (art.id != null && !keptIds.contains(art.id)) {
        if (art.localImagePath != null) {
          final file = File(art.localImagePath!);
          if (await file.exists()) {
            await file.delete();
          }
        }
        await Artwork.db.deleteRow(session, art);
      }
    }

    if (mediaKind == MediaKind.episode && saved.isNotEmpty) {
      final thumb = saved.firstWhere(
        (a) => a.aspect.toLowerCase() == 'thumb',
        orElse: () => saved.first,
      );
      await _syncEpisodeThumb(session, mediaId, thumb.url);
    }
  }

  /// Regenerates NFO XML from Postgres and writes it to disk.
  Future<String> exportNfo(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
  }) async {
    final xml = await buildNfoXml(session, mediaKind: mediaKind, mediaId: mediaId);
    final path = await _nfoPathFor(session, mediaKind: mediaKind, mediaId: mediaId);
    await _library.writeTextFile(session, path, xml);

    final snapshot = await NfoSnapshot.db.findFirstRow(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    final now = DateTime.now().toUtc();
    if (snapshot == null) {
      await NfoSnapshot.db.insertRow(
        session,
        NfoSnapshot(
          mediaKind: mediaKind,
          mediaId: mediaId,
          filePath: path,
          originalXml: xml,
          lastExportedXml: xml,
          importedAt: now,
          exportedAt: now,
        ),
      );
    } else {
      snapshot.lastExportedXml = xml;
      snapshot.exportedAt = now;
      snapshot.filePath = path;
      await NfoSnapshot.db.updateRow(session, snapshot);
    }
    return path;
  }

  /// Restores NFO to disk from stored snapshot (offline / no scrapers).
  Future<String> restoreNfo(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    bool preferOriginal = true,
  }) async {
    final snapshot = await NfoSnapshot.db.findFirstRow(
      session,
      where: (t) => t.mediaKind.equals(mediaKind) & t.mediaId.equals(mediaId),
    );
    if (snapshot == null) {
      throw AppException(
        message: 'No NFO snapshot stored for this media item',
        details: '$mediaKind:$mediaId',
      );
    }

    final xml = preferOriginal
        ? snapshot.originalXml
        : (snapshot.lastExportedXml ?? snapshot.originalXml);

    await _library.writeTextFile(session, snapshot.filePath, xml);
    snapshot.exportedAt = DateTime.now().toUtc();
    await NfoSnapshot.db.updateRow(session, snapshot);
    return snapshot.filePath;
  }

  Future<String> buildNfoXml(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
  }) async {
    switch (mediaKind) {
      case MediaKind.tvShow:
        final detail = await getTvShowDetail(session, mediaId);
        return _nfoWriter.writeTvShow(
          tvShow: detail.tvShow,
          ratings: detail.ratings,
          artwork: detail.artwork,
          externalIds: detail.externalIds,
          namedSeasons: detail.namedSeasons,
          credits: detail.credits,
        );
      case MediaKind.episode:
        final detail = await getEpisodeDetail(session, mediaId);
        return _nfoWriter.writeEpisode(
          episode: detail.episode,
          ratings: detail.ratings,
          artwork: detail.artwork,
          externalIds: detail.externalIds,
          credits: detail.credits,
        );
      case MediaKind.movie:
        final detail = await getMovieDetail(session, mediaId);
        return _nfoWriter.writeMovie(
          movie: detail.movie,
          ratings: detail.ratings,
          artwork: detail.artwork,
          externalIds: detail.externalIds,
          credits: detail.credits,
        );
      case MediaKind.musicVideo:
        final detail = await getMusicVideoDetail(session, mediaId);
        return _nfoWriter.writeMusicVideo(
          musicVideo: detail.musicVideo,
          ratings: detail.ratings,
          artwork: detail.artwork,
          externalIds: detail.externalIds,
          credits: detail.credits,
        );
      case MediaKind.album:
        final detail = await getAlbumDetail(session, mediaId);
        return _nfoWriter.writeAlbum(
          album: detail.album,
          artistCredits: detail.artistCredits,
          artwork: detail.artwork,
          externalIds: detail.externalIds,
        );
      case MediaKind.artist:
        final detail = await getArtistDetail(session, mediaId);
        return _nfoWriter.writeArtist(
          artist: detail.artist,
          artwork: detail.artwork,
          externalIds: detail.externalIds,
        );
    }
  }

  Future<String> _nfoPathFor(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
  }) async {
    switch (mediaKind) {
      case MediaKind.tvShow:
        final show = await TvShow.db.findById(session, mediaId);
        if (show?.nfoPath == null) {
          throw AppException(message: 'TV show has no nfoPath');
        }
        return show!.nfoPath!;
      case MediaKind.episode:
        final episode = await Episode.db.findById(session, mediaId);
        if (episode?.nfoPath == null) {
          throw AppException(message: 'Episode has no nfoPath');
        }
        return episode!.nfoPath!;
      case MediaKind.movie:
        final movie = await Movie.db.findById(session, mediaId);
        if (movie?.nfoPath == null) {
          throw AppException(message: 'Movie has no nfoPath');
        }
        return movie!.nfoPath!;
      case MediaKind.musicVideo:
        final musicVideo = await MusicVideo.db.findById(session, mediaId);
        if (musicVideo?.nfoPath == null) {
          throw AppException(message: 'Music video has no nfoPath');
        }
        return musicVideo!.nfoPath!;
      case MediaKind.album:
        final album = await Album.db.findById(session, mediaId);
        if (album?.nfoPath == null) {
          throw AppException(message: 'Album has no nfoPath');
        }
        return album!.nfoPath!;
      case MediaKind.artist:
        final artist = await Artist.db.findById(session, mediaId);
        if (artist?.nfoPath == null) {
          throw AppException(message: 'Artist has no nfoPath');
        }
        return artist!.nfoPath!;
    }
  }

  Future<SubtitleTrackDetail> importSrt(
    Session session, {
    required String srtPath,
    int? episodeId,
    int? movieId,
    String? language,
  }) async {
    final content = await _library.readTextFile(session, srtPath);
    return importSrtContent(
      session,
      content: content,
      fileName: p.basename(srtPath),
      logicalPath: srtPath,
      episodeId: episodeId,
      movieId: movieId,
      language: language,
    );
  }

  /// Import SRT from uploaded content (no server disk required for the source).
  Future<SubtitleTrackDetail> importSrtContent(
    Session session, {
    required String content,
    required String fileName,
    String? logicalPath,
    int? episodeId,
    int? movieId,
    String? language,
  }) async {
    final srtPath = logicalPath ??
        p.join(LibraryPathService.dockerMediaMount, p.basename(fileName));
    final cues = _srtService.parse(content);
    final now = DateTime.now().toUtc();
    final resolvedEpisodeId =
        episodeId ?? await _guessEpisodeIdForSrt(session, srtPath);
    final resolvedMovieId =
        movieId ?? await _guessMovieIdForSrt(session, srtPath);
    final resolvedLanguage = language ?? _languageFromSrtPath(srtPath);

    if (resolvedEpisodeId == null && resolvedMovieId == null) {
      throw AppException(
        message: 'No matching movie or episode found for subtitle',
        details:
            'Import the matching .nfo first, using the same base filename '
            '(e.g. Movie.nfo + Movie.srt or Movie.en.srt).',
      );
    }

    final existing = await SubtitleTrack.db.findFirstRow(
      session,
      where: (t) => t.filePath.equals(srtPath),
    );

    final track = existing == null
        ? await SubtitleTrack.db.insertRow(
            session,
            SubtitleTrack(
              episodeId: resolvedEpisodeId,
              movieId: resolvedMovieId,
              language: resolvedLanguage,
              filePath: srtPath,
              encoding: 'utf-8',
              importedAt: now,
              updatedAt: now,
            ),
          )
        : await SubtitleTrack.db.updateRow(
            session,
            existing
              ..episodeId = resolvedEpisodeId ?? existing.episodeId
              ..movieId = resolvedMovieId ?? existing.movieId
              ..language = resolvedLanguage ?? existing.language
              ..updatedAt = now,
          );

    await SubtitleCue.db.deleteWhere(
      session,
      where: (t) => t.trackId.equals(track.id!),
    );

    final savedCues = <SubtitleCue>[];
    for (final cue in cues) {
      savedCues.add(
        await SubtitleCue.db.insertRow(
          session,
          SubtitleCue(
            trackId: track.id!,
            index: cue.index,
            startMs: cue.startMs,
            endMs: cue.endMs,
            text: cue.text,
          ),
        ),
      );
    }

    return SubtitleTrackDetail(track: track, cues: savedCues);
  }

  /// Bulk import SRT uploads after matching NFOs are already in the database.
  Future<ImportBatchResult> importSrtBatch(
    Session session,
    List<SrtUpload> uploads,
  ) async {
    final items = <ImportItemResult>[];
    var successCount = 0;
    var failureCount = 0;

    for (final upload in uploads) {
      try {
        final detail = await importSrtContent(
          session,
          content: upload.content,
          fileName: upload.fileName,
        );
        final summary = await _subtitleImportSummary(session, detail);
        items.add(
          ImportItemResult(
            fileName: upload.fileName,
            success: true,
            result: summary,
          ),
        );
        successCount++;
      } catch (e) {
        items.add(
          ImportItemResult(
            fileName: upload.fileName,
            success: false,
            error: '$e',
          ),
        );
        failureCount++;
      }
    }

    return ImportBatchResult(
      items: items,
      successCount: successCount,
      failureCount: failureCount,
    );
  }

  Future<ImportResult> _subtitleImportSummary(
    Session session,
    SubtitleTrackDetail detail,
  ) async {
    final track = detail.track;
    if (track.movieId != null) {
      final movie = await Movie.db.findById(session, track.movieId!);
      return ImportResult(
        mediaKind: MediaKind.movie,
        mediaId: track.movieId!,
        nfoPath: track.filePath,
        title: movie?.title ?? 'Movie subtitles',
        created: true,
      );
    }
    if (track.episodeId != null) {
      final episode = await Episode.db.findById(session, track.episodeId!);
      final label = episode == null
          ? 'Episode subtitles'
          : 'S${episode.season.toString().padLeft(2, '0')}'
              'E${episode.episodeNumber.toString().padLeft(2, '0')} · '
              '${episode.title}';
      return ImportResult(
        mediaKind: MediaKind.episode,
        mediaId: track.episodeId!,
        nfoPath: track.filePath,
        title: label,
        created: true,
      );
    }
    throw AppException(message: 'Subtitle track is not linked to media');
  }

  Future<SubtitleTrackDetail> getSubtitleTrack(
    Session session,
    int trackId,
  ) async {
    final track = await SubtitleTrack.db.findById(session, trackId);
    if (track == null) {
      throw AppException(message: 'Subtitle track not found', details: '$trackId');
    }
    final cues = await SubtitleCue.db.find(
      session,
      where: (t) => t.trackId.equals(trackId),
      orderBy: (t) => t.index,
    );
    return SubtitleTrackDetail(track: track, cues: cues);
  }

  Future<SubtitleTrackDetail> saveSubtitleCues(
    Session session, {
    required int trackId,
    required List<SubtitleCue> cues,
  }) async {
    final track = await SubtitleTrack.db.findById(session, trackId);
    if (track == null) {
      throw AppException(message: 'Subtitle track not found', details: '$trackId');
    }

    final normalized = <SubtitleCue>[];
    for (var i = 0; i < cues.length; i++) {
      final cue = cues[i];
      if (cue.endMs <= cue.startMs) {
        throw AppException(
          message: 'Cue end must be after start',
          details: 'Cue ${i + 1}: ${cue.startMs} → ${cue.endMs}',
        );
      }
      if (cue.startMs < 0 || cue.endMs < 0) {
        throw AppException(message: 'Cue times cannot be negative');
      }
      normalized.add(
        SubtitleCue(
          trackId: trackId,
          index: i + 1,
          startMs: cue.startMs,
          endMs: cue.endMs,
          text: cue.text.trim().isEmpty ? ' ' : cue.text,
        ),
      );
    }

    await SubtitleCue.db.deleteWhere(
      session,
      where: (t) => t.trackId.equals(trackId),
    );

    final saved = <SubtitleCue>[];
    for (final cue in normalized) {
      saved.add(await SubtitleCue.db.insertRow(session, cue));
    }

    track.updatedAt = DateTime.now().toUtc();
    await SubtitleTrack.db.updateRow(session, track);
    return SubtitleTrackDetail(track: track, cues: saved);
  }

  /// Create an empty subtitle track for a movie or episode so cues can be authored.
  Future<SubtitleTrackDetail> createSubtitleTrack(
    Session session, {
    int? movieId,
    int? episodeId,
    String? language,
  }) async {
    if ((movieId == null) == (episodeId == null)) {
      throw AppException(
        message: 'Provide exactly one of movieId or episodeId',
      );
    }

    String? nfoPath;
    String titleStem;
    if (movieId != null) {
      final movie = await Movie.db.findById(session, movieId);
      if (movie == null) {
        throw AppException(message: 'Movie not found', details: '$movieId');
      }
      nfoPath = movie.nfoPath;
      titleStem = movie.title;
    } else {
      final episode = await Episode.db.findById(session, episodeId!);
      if (episode == null) {
        throw AppException(message: 'Episode not found', details: '$episodeId');
      }
      nfoPath = episode.nfoPath;
      titleStem =
          'S${episode.season.toString().padLeft(2, '0')}'
          'E${episode.episodeNumber.toString().padLeft(2, '0')}';
    }

    final lang = language?.trim();
    final filePath = _defaultSrtPath(
      nfoPath: nfoPath,
      titleStem: titleStem,
      language: lang,
    );

    final existing = await SubtitleTrack.db.findFirstRow(
      session,
      where: (t) => t.filePath.equals(filePath),
    );
    if (existing != null) {
      return getSubtitleTrack(session, existing.id!);
    }

    final now = DateTime.now().toUtc();
    final track = await SubtitleTrack.db.insertRow(
      session,
      SubtitleTrack(
        movieId: movieId,
        episodeId: episodeId,
        language: (lang == null || lang.isEmpty) ? null : lang,
        filePath: filePath,
        encoding: 'utf-8',
        importedAt: now,
        updatedAt: now,
      ),
    );
    return SubtitleTrackDetail(track: track, cues: []);
  }

  String _defaultSrtPath({
    required String? nfoPath,
    required String titleStem,
    String? language,
  }) {
    final basePath = (nfoPath != null && nfoPath.trim().isNotEmpty)
        ? nfoPath
        : p.join(
            LibraryPathService.dockerMediaMount,
            '${titleStem.replaceAll(RegExp(r'[^\w\s\-]+'), '').trim().replaceAll(RegExp(r'\s+'), '_')}.nfo',
          );
    final dir = p.dirname(basePath);
    final stem = p.basenameWithoutExtension(basePath);
    final langSuffix =
        (language != null && language.isNotEmpty) ? '.$language' : '';
    return p.join(dir, '$stem$langSuffix.srt');
  }

  Future<String> exportSrt(Session session, int trackId) async {
    final detail = await getSubtitleTrack(session, trackId);
    final content = _srtService.write(detail.cues);
    await _library.writeTextFile(session, detail.track.filePath, content);
    return detail.track.filePath;
  }

  Future<String> previewSrt(Session session, int trackId) async {
    final detail = await getSubtitleTrack(session, trackId);
    return _srtService.write(detail.cues);
  }

  /// Download a remote .srt (or .zip containing .srt) and replace cues on [trackId].
  Future<SubtitleTrackDetail> importSrtFromUrl(
    Session session, {
    required int trackId,
    required String url,
  }) async {
    // Ensure track exists before downloading.
    await getSubtitleTrack(session, trackId);
    final text = await _srtDownload.downloadSrtText(url);
    final parsed = _srtService.parse(text);
    if (parsed.isEmpty) {
      throw AppException(
        message: 'No subtitle cues found in downloaded file',
      );
    }
    final cues = [
      for (var i = 0; i < parsed.length; i++)
        SubtitleCue(
          trackId: trackId,
          index: i + 1,
          startMs: parsed[i].startMs,
          endMs: parsed[i].endMs,
          text: parsed[i].text,
        ),
    ];
    return saveSubtitleCues(session, trackId: trackId, cues: cues);
  }

  Future<int?> _guessEpisodeIdForSrt(Session session, String srtPath) async {
    for (final candidate in _srtStemCandidates(srtPath)) {
      final nfoPath = p.join(p.dirname(srtPath), '$candidate.nfo');
      final episode = await Episode.db.findFirstRow(
        session,
        where: (t) => t.nfoPath.equals(nfoPath),
      );
      if (episode != null) return episode.id;
    }
    return null;
  }

  Future<int?> _guessMovieIdForSrt(Session session, String srtPath) async {
    for (final candidate in _srtStemCandidates(srtPath)) {
      final nfoPath = p.join(p.dirname(srtPath), '$candidate.nfo');
      final movie = await Movie.db.findFirstRow(
        session,
        where: (t) => t.nfoPath.equals(nfoPath),
      );
      if (movie != null) return movie.id;
    }
    return null;
  }

  /// Stems used to match `Movie.srt` / `Movie.en.srt` to `Movie.nfo`.
  Set<String> _srtStemCandidates(String srtPath) {
    final stem = p.basenameWithoutExtension(srtPath);
    return {
      stem,
      stem.replaceAll(RegExp(r'\.[a-z]{2,3}$', caseSensitive: false), ''),
    };
  }

  String? _languageFromSrtPath(String srtPath) {
    final stem = p.basenameWithoutExtension(srtPath);
    final match =
        RegExp(r'\.([a-z]{2,3})$', caseSensitive: false).firstMatch(stem);
    return match?.group(1)?.toLowerCase();
  }

  Future<List<Person>> searchPeople(Session session, String query) {
    final q = query.trim();
    if (q.isEmpty) {
      return Person.db.find(session, orderBy: (t) => t.name, limit: 100);
    }
    return Person.db.find(
      session,
      where: (t) => t.name.ilike('%$q%'),
      orderBy: (t) => t.name,
      limit: 100,
    );
  }
}
