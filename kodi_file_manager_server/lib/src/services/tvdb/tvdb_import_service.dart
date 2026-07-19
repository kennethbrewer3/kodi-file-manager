import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/artwork/artwork_image_service.dart';
import 'package:kodi_file_manager_server/src/services/library/library_path_service.dart';
import 'package:kodi_file_manager_server/src/services/media/media_repository.dart';
import 'package:kodi_file_manager_server/src/services/person/person_image_service.dart';
import 'package:path/path.dart' as p;
import 'package:serverpod/serverpod.dart';

import 'tvdb_client.dart';
import 'tvdb_url_parser.dart';

class TvdbImportService {
  TvdbImportService({
    TvdbClient? client,
    TvdbUrlParser? urlParser,
    MediaRepository? mediaRepository,
    ArtworkImageService? artworkImages,
    PersonImageService? personImages,
  })  : _client = client ?? TvdbClient(),
        _urls = urlParser ?? TvdbUrlParser(),
        _repo = mediaRepository ?? MediaRepository(),
        _artworkImages = artworkImages ?? ArtworkImageService(),
        _personImages = personImages ?? PersonImageService();

  final TvdbClient _client;
  final TvdbUrlParser _urls;
  final MediaRepository _repo;
  final ArtworkImageService _artworkImages;
  final PersonImageService _personImages;

  Future<TvdbImportResult> importFromUrl(Session session, String url) async {
    final ref = _urls.parse(url);
    final base = await _client.resolveBase(ref);
    final id = base['id'];
    if (id is! int) {
      throw AppException(
        message: 'TVDB response missing id',
        details: url,
      );
    }

    switch (ref.kind) {
      case TvdbEntityKind.series:
        return _importSeries(session, id);
      case TvdbEntityKind.movie:
        return _importMovie(session, id);
    }
  }

  Future<TvdbImportResult> _importSeries(Session session, int tvdbId) async {
    final data = await _client.getSeriesExtended(tvdbId);
    final episodes = await _client.getAllSeriesEpisodes(tvdbId);
    final now = DateTime.now().toUtc();

    final title = _englishName(data) ?? 'Untitled';
    final plot = _englishOverview(data);
    final firstAired = _parseDate(data['firstAired'] as String?);
    final year = _yearFrom(firstAired) ??
        int.tryParse('${data['year'] ?? ''}');
    final genres = _genreNames(data['genres']);
    final studio = _studioName(data);
    final status = _statusName(data['status']);
    final runtime = data['averageRuntime'] as int?;
    final mpaa = _contentRating(data['contentRatings']);
    final safeTitle = _safePathSegment(title);
    final nfoPath = p.join(
      LibraryPathService.dockerMediaMount,
      'TV Shows',
      safeTitle,
      'tvshow.nfo',
    );

    final existing = await _findByTvdbId(session, MediaKind.tvShow, tvdbId);
    TvShow? existingShow;
    if (existing != null) {
      existingShow = await TvShow.db.findById(session, existing);
    }

    final show = TvShow(
      id: existingShow?.id,
      title: title,
      originalTitle: data['name'] as String?,
      showTitle: title,
      plot: plot,
      outline: plot,
      mpaa: mpaa,
      certification: mpaa,
      studio: studio,
      genres: genres.isEmpty ? null : genres,
      premiered: firstAired,
      year: year,
      status: status,
      runtime: runtime,
      seasonCount: _uniqueSeasonCount(episodes),
      episodeCount: episodes.length,
      nfoPath: existingShow?.nfoPath ?? nfoPath,
      directoryPath: existingShow?.directoryPath ??
          p.dirname(existingShow?.nfoPath ?? nfoPath),
      createdAt: existingShow?.createdAt ?? now,
      updatedAt: now,
    );

    final saved = existingShow == null
        ? await TvShow.db.insertRow(session, show)
        : await TvShow.db.updateRow(session, show);

    final externalIds = _externalIds(
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      tvdbId: tvdbId,
      remoteIds: data['remoteIds'],
    );
    final artwork = _artworkRows(
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      primaryImage: data['image'] as String?,
      artworks: data['artworks'],
    );
    final credits = _creditDrafts(data['characters']);
    final ratings = _ratings(
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      score: data['score'],
    );

    await _repo.replaceExternalIds(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      externalIds: externalIds,
    );
    await _repo.replaceArtwork(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      artwork: artwork,
    );
    await _applyCredits(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      characters: data['characters'],
      drafts: credits,
    );
    await _repo.replaceRatings(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      ratings: ratings,
    );
    await _artworkImages.ensureDownloadedForMedia(
      session,
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
    );

    final namedSeasons = <int, String>{};
    for (final season in (data['seasons'] as List?) ?? const []) {
      if (season is! Map<String, dynamic>) continue;
      final number = season['number'] as int?;
      final name = season['name'] as String?;
      if (number == null || name == null || name.trim().isEmpty) continue;
      if (name.trim().toLowerCase() == 'season $number') continue;
      namedSeasons[number] = name.trim();
    }
    await _repo.replaceNamedSeasons(
      session,
      tvShowId: saved.id!,
      seasons: [
        for (final entry in namedSeasons.entries)
          NamedSeason(tvShowId: saved.id!, number: entry.key, name: entry.value),
      ],
    );

    var episodeCount = 0;
    for (final ep in episodes) {
      final season = ep['seasonNumber'] as int?;
      final number = ep['number'] as int?;
      if (season == null || number == null) continue;
      if (season < 0 || number < 0) continue;
      // Skip empty placeholders (season > 0 with episode 0).
      if (season > 0 && number == 0) continue;

      final epTitle = (ep['name'] as String?)?.trim();
      final resolvedTitle =
          (epTitle == null || epTitle.isEmpty) ? 'Episode $number' : epTitle;
      final aired = _parseDate(ep['aired'] as String?);
      final epId = ep['id'];
      final epTvdbId = epId is int ? epId : int.tryParse('$epId');
      final epNfo = p.join(
        p.dirname(saved.nfoPath ?? nfoPath),
        'Season ${season.toString().padLeft(2, '0')}',
        '$safeTitle - S${season.toString().padLeft(2, '0')}'
            'E${number.toString().padLeft(2, '0')}.nfo',
      );

      final existingEp = await Episode.db.findFirstRow(
        session,
        where: (t) =>
            t.tvShowId.equals(saved.id!) &
            t.season.equals(season) &
            t.episodeNumber.equals(number),
      );

      final episode = Episode(
        id: existingEp?.id,
        tvShowId: saved.id!,
        title: resolvedTitle,
        showTitle: title,
        plot: ep['overview'] as String?,
        outline: ep['overview'] as String?,
        season: season,
        episodeNumber: number,
        runtime: ep['runtime'] as int?,
        aired: aired,
        premiered: aired,
        year: _yearFrom(aired) ?? int.tryParse('${ep['year'] ?? ''}'),
        thumb: ep['image'] as String?,
        nfoPath: existingEp?.nfoPath ?? epNfo,
        createdAt: existingEp?.createdAt ?? now,
        updatedAt: now,
      );

      final savedEp = existingEp == null
          ? await Episode.db.insertRow(session, episode)
          : await Episode.db.updateRow(session, episode);

      final epExternal = <ExternalId>[
        if (epTvdbId != null)
          ExternalId(
            mediaKind: MediaKind.episode,
            mediaId: savedEp.id!,
            type: 'tvdb',
            value: '$epTvdbId',
            isDefault: true,
          ),
      ];
      await _repo.replaceExternalIds(
        session,
        mediaKind: MediaKind.episode,
        mediaId: savedEp.id!,
        externalIds: epExternal,
      );

      final thumbUrl = (ep['image'] as String?)?.trim();
      if (thumbUrl != null && thumbUrl.isNotEmpty) {
        await _repo.replaceArtwork(
          session,
          mediaKind: MediaKind.episode,
          mediaId: savedEp.id!,
          artwork: [
            Artwork(
              mediaKind: MediaKind.episode,
              mediaId: savedEp.id!,
              aspect: 'thumb',
              url: thumbUrl,
              sortOrder: 0,
            ),
          ],
        );
        await _artworkImages.ensureDownloadedForMedia(
          session,
          mediaKind: MediaKind.episode,
          mediaId: savedEp.id!,
        );
      }

      episodeCount++;
    }

    return TvdbImportResult(
      mediaKind: MediaKind.tvShow,
      mediaId: saved.id!,
      title: saved.title,
      created: existingShow == null,
      nfoPath: saved.nfoPath ?? nfoPath,
      episodeCount: episodeCount,
      message: existingShow == null
          ? 'Imported series with $episodeCount episodes'
          : 'Updated series with $episodeCount episodes',
    );
  }

  Future<TvdbImportResult> _importMovie(Session session, int tvdbId) async {
    final data = await _client.getMovieExtended(tvdbId);
    final now = DateTime.now().toUtc();

    final title = _englishName(data) ?? 'Untitled';
    final plot = _englishOverview(data);
    final tagline = _englishTagline(data);
    final release = _firstReleaseDate(data);
    final year = _yearFrom(release) ?? int.tryParse('${data['year'] ?? ''}');
    final genres = _genreNames(data['genres']);
    final countries = _countryNames(data['production_countries']);
    final studio = _movieStudioName(data);
    final runtime = data['runtime'] as int?;
    final mpaa = _contentRating(data['contentRatings']);
    final safeTitle = _safePathSegment(title);
    final nfoPath = p.join(
      LibraryPathService.dockerMediaMount,
      'Movies',
      safeTitle,
      'movie.nfo',
    );

    final existingId = await _findByTvdbId(session, MediaKind.movie, tvdbId);
    Movie? existing;
    if (existingId != null) {
      existing = await Movie.db.findById(session, existingId);
    }

    final movie = Movie(
      id: existing?.id,
      title: title,
      originalTitle: data['name'] as String?,
      plot: plot,
      outline: plot,
      tagline: tagline,
      mpaa: mpaa,
      certification: mpaa,
      studio: studio,
      genres: genres.isEmpty ? null : genres,
      countries: countries.isEmpty ? null : countries,
      premiered: release,
      year: year,
      runtime: runtime,
      status: _statusName(data['status']),
      nfoPath: existing?.nfoPath ?? nfoPath,
      directoryPath:
          existing?.directoryPath ?? p.dirname(existing?.nfoPath ?? nfoPath),
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final saved = existing == null
        ? await Movie.db.insertRow(session, movie)
        : await Movie.db.updateRow(session, movie);

    await _repo.replaceExternalIds(
      session,
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
      externalIds: _externalIds(
        mediaKind: MediaKind.movie,
        mediaId: saved.id!,
        tvdbId: tvdbId,
        remoteIds: data['remoteIds'],
      ),
    );
    await _repo.replaceArtwork(
      session,
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
      artwork: _artworkRows(
        mediaKind: MediaKind.movie,
        mediaId: saved.id!,
        primaryImage: data['image'] as String?,
        artworks: data['artworks'],
      ),
    );
    await _applyCredits(
      session,
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
      characters: data['characters'],
      drafts: _creditDrafts(data['characters']),
    );
    await _repo.replaceRatings(
      session,
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
      ratings: _ratings(
        mediaKind: MediaKind.movie,
        mediaId: saved.id!,
        score: data['score'],
      ),
    );
    await _artworkImages.ensureDownloadedForMedia(
      session,
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
    );

    return TvdbImportResult(
      mediaKind: MediaKind.movie,
      mediaId: saved.id!,
      title: saved.title,
      created: existing == null,
      nfoPath: saved.nfoPath ?? nfoPath,
      episodeCount: 0,
      message: existing == null ? 'Imported movie' : 'Updated movie',
    );
  }

  Future<int?> _findByTvdbId(
    Session session,
    MediaKind kind,
    int tvdbId,
  ) async {
    final row = await ExternalId.db.findFirstRow(
      session,
      where: (t) =>
          t.mediaKind.equals(kind) &
          t.type.equals('tvdb') &
          t.value.equals('$tvdbId'),
    );
    return row?.mediaId;
  }

  Future<void> _applyCredits(
    Session session, {
    required MediaKind mediaKind,
    required int mediaId,
    required Object? characters,
    required List<CreditDraft> drafts,
  }) async {
    // Prefer drafts built with person names; attach thumbs via person upsert.
    final enriched = <CreditDraft>[];
    final list = (characters as List?) ?? const [];
    for (var i = 0; i < drafts.length; i++) {
      final draft = drafts[i];
      String? thumb;
      if (i < list.length && list[i] is Map<String, dynamic>) {
        final c = list[i] as Map<String, dynamic>;
        thumb = (c['personImgURL'] as String?) ?? (c['image'] as String?);
      }
      final person = await _upsertPerson(
        session,
        name: draft.personName,
        thumb: thumb,
      );
      enriched.add(
        CreditDraft(
          personId: person.id,
          personName: draft.personName,
          role: draft.role,
          character: draft.character,
          sortOrder: draft.sortOrder,
        ),
      );
    }
    await _repo.replaceCredits(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      drafts: enriched,
    );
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

  List<ExternalId> _externalIds({
    required MediaKind mediaKind,
    required int mediaId,
    required int tvdbId,
    required Object? remoteIds,
  }) {
    final ids = <ExternalId>[
      ExternalId(
        mediaKind: mediaKind,
        mediaId: mediaId,
        type: 'tvdb',
        value: '$tvdbId',
        isDefault: true,
      ),
    ];
    for (final remote in (remoteIds as List?) ?? const []) {
      if (remote is! Map<String, dynamic>) continue;
      final value = '${remote['id'] ?? ''}'.trim();
      if (value.isEmpty) continue;
      final source = (remote['sourceName'] as String?)?.trim().toLowerCase();
      final String? type;
      if (source == 'imdb') {
        type = 'imdb';
      } else if (source == 'themoviedb' || source == 'tmdb') {
        type = 'tmdb';
      } else if (source == 'official website' || source == 'website') {
        type = 'website';
      } else if (source == null || source.isEmpty) {
        type = null;
      } else {
        type = source;
      }
      if (type == null || type == 'tvdb') continue;
      if (ids.any((e) => e.type == type && e.value == value)) continue;
      ids.add(
        ExternalId(
          mediaKind: mediaKind,
          mediaId: mediaId,
          type: type,
          value: value,
          isDefault: false,
        ),
      );
    }
    return ids;
  }

  List<Artwork> _artworkRows({
    required MediaKind mediaKind,
    required int mediaId,
    required String? primaryImage,
    required Object? artworks,
  }) {
    final rows = <Artwork>[];
    var order = 0;

    void add(String? url, String aspect) {
      final trimmed = url?.trim();
      if (trimmed == null || trimmed.isEmpty) return;
      if (rows.any((a) => a.url == trimmed)) return;
      rows.add(
        Artwork(
          mediaKind: mediaKind,
          mediaId: mediaId,
          aspect: aspect,
          url: trimmed,
          sortOrder: order++,
        ),
      );
    }

    add(primaryImage, 'poster');

    final scored = <({String url, String aspect, num score})>[];
    for (final art in (artworks as List?) ?? const []) {
      if (art is! Map<String, dynamic>) continue;
      final url = art['image'] as String?;
      if (url == null || url.trim().isEmpty) continue;
      final type = art['type'];
      final typeId = type is int ? type : int.tryParse('$type');
      final aspect = _aspectForArtworkType(typeId);
      if (aspect == null) continue;
      final score = art['score'];
      scored.add((
        url: url.trim(),
        aspect: aspect,
        score: score is num ? score : 0,
      ));
    }
    scored.sort((a, b) => b.score.compareTo(a.score));

    var posters = 0;
    var fanarts = 0;
    for (final item in scored) {
      if (item.aspect == 'poster') {
        if (posters >= 5) continue;
        posters++;
      } else if (item.aspect == 'fanart') {
        if (fanarts >= 5) continue;
        fanarts++;
      } else {
        continue;
      }
      add(item.url, item.aspect);
    }

    return rows;
  }

  String? _aspectForArtworkType(int? typeId) {
    // Common TVDB artwork type ids (see /artwork/types).
    switch (typeId) {
      case 2: // series poster
      case 7: // season poster
      case 14: // movie poster
        return 'poster';
      case 3: // series background
      case 8: // season background
      case 15: // movie background
        return 'fanart';
      default:
        return null;
    }
  }

  List<CreditDraft> _creditDrafts(Object? characters) {
    final drafts = <CreditDraft>[];
    var order = 0;
    for (final c in (characters as List?) ?? const []) {
      if (c is! Map<String, dynamic>) continue;
      final personName = (c['personName'] as String?)?.trim();
      if (personName == null || personName.isEmpty) continue;
      final peopleType = (c['peopleType'] as String?)?.toLowerCase() ?? '';
      final CreditRole role;
      if (peopleType == 'director') {
        role = CreditRole.director;
      } else if (peopleType == 'writer') {
        role = CreditRole.writer;
      } else if (peopleType == 'producer' ||
          peopleType == 'executive producer') {
        role = CreditRole.producer;
      } else {
        role = CreditRole.actor;
      }
      // Keep cast list manageable for v1.
      if (role == CreditRole.actor && order >= 40) continue;
      final character = (c['name'] as String?)?.trim();
      drafts.add(
        CreditDraft(
          personName: personName,
          role: role,
          character: role == CreditRole.actor ? character : null,
          sortOrder: order++,
        ),
      );
    }
    return drafts;
  }

  List<Rating> _ratings({
    required MediaKind mediaKind,
    required int mediaId,
    required Object? score,
  }) {
    final value = score is num ? score.toDouble() : double.tryParse('$score');
    if (value == null || value <= 0) return const [];
    return [
      Rating(
        mediaKind: mediaKind,
        mediaId: mediaId,
        name: 'tvdb',
        value: value > 10 ? value / 10 : value,
        max: 10,
        isDefault: true,
      ),
    ];
  }

  String? _englishName(Map<String, dynamic> data) {
    final translations = data['translations'];
    if (translations is Map<String, dynamic>) {
      final nameTranslations = translations['nameTranslations'];
      if (nameTranslations is List) {
        for (final t in nameTranslations) {
          if (t is Map<String, dynamic> &&
              (t['language'] == 'eng' || t['language'] == 'en') &&
              (t['name'] as String?)?.isNotEmpty == true) {
            return t['name'] as String;
          }
        }
      }
    }
    return data['name'] as String?;
  }

  String? _englishOverview(Map<String, dynamic> data) {
    final direct = data['overview'] as String?;
    if (direct != null && direct.trim().isNotEmpty) return direct.trim();
    final translations = data['translations'];
    if (translations is Map<String, dynamic>) {
      final overviewTranslations = translations['overviewTranslations'];
      if (overviewTranslations is List) {
        for (final t in overviewTranslations) {
          if (t is Map<String, dynamic> &&
              (t['language'] == 'eng' || t['language'] == 'en') &&
              (t['overview'] as String?)?.isNotEmpty == true) {
            return (t['overview'] as String).trim();
          }
        }
      }
      // Some payloads nest eng under translations map directly.
      final eng = translations['eng'];
      if (eng is Map<String, dynamic>) {
        final overview = eng['overview'] as String?;
        if (overview != null && overview.trim().isNotEmpty) {
          return overview.trim();
        }
      }
    }
    return null;
  }

  String? _englishTagline(Map<String, dynamic> data) {
    final translations = data['translations'];
    if (translations is Map<String, dynamic>) {
      final nameTranslations = translations['nameTranslations'];
      if (nameTranslations is List) {
        for (final t in nameTranslations) {
          if (t is Map<String, dynamic> &&
              (t['language'] == 'eng' || t['language'] == 'en')) {
            final tagline = t['tagline'] as String?;
            if (tagline != null && tagline.trim().isNotEmpty) {
              return tagline.trim();
            }
          }
        }
      }
    }
    return null;
  }

  List<String> _genreNames(Object? genres) {
    final names = <String>[];
    for (final g in (genres as List?) ?? const []) {
      if (g is Map<String, dynamic>) {
        final name = (g['name'] as String?)?.trim();
        if (name != null && name.isNotEmpty) names.add(name);
      }
    }
    return names;
  }

  List<String> _countryNames(Object? countries) {
    final names = <String>[];
    for (final c in (countries as List?) ?? const []) {
      if (c is Map<String, dynamic>) {
        final name = (c['name'] as String?)?.trim() ??
            (c['country'] as String?)?.trim();
        if (name != null && name.isNotEmpty) names.add(name);
      }
    }
    return names;
  }

  String? _studioName(Map<String, dynamic> data) {
    final network = data['originalNetwork'] ?? data['latestNetwork'];
    if (network is Map<String, dynamic>) {
      final name = (network['name'] as String?)?.trim();
      if (name != null && name.isNotEmpty) return name;
    }
    final companies = data['companies'];
    if (companies is List) {
      for (final c in companies) {
        if (c is Map<String, dynamic>) {
          final name = (c['name'] as String?)?.trim();
          if (name != null && name.isNotEmpty) return name;
        }
      }
    }
    return null;
  }

  String? _movieStudioName(Map<String, dynamic> data) {
    final studios = data['studios'];
    if (studios is List) {
      for (final s in studios) {
        if (s is Map<String, dynamic>) {
          final name = (s['name'] as String?)?.trim();
          if (name != null && name.isNotEmpty) return name;
        }
      }
    }
    final companies = data['companies'];
    if (companies is Map<String, dynamic>) {
      final studio = companies['studio'];
      if (studio is List) {
        for (final s in studio) {
          if (s is Map<String, dynamic>) {
            final name = (s['name'] as String?)?.trim();
            if (name != null && name.isNotEmpty) return name;
          }
        }
      }
    }
    return _studioName(data);
  }

  String? _statusName(Object? status) {
    if (status is Map<String, dynamic>) {
      return status['name'] as String? ?? status['recordType'] as String?;
    }
    return status as String?;
  }

  String? _contentRating(Object? ratings) {
    String? usa;
    String? any;
    for (final r in (ratings as List?) ?? const []) {
      if (r is! Map<String, dynamic>) continue;
      final name = (r['name'] as String?)?.trim() ??
          (r['fullName'] as String?)?.trim();
      if (name == null || name.isEmpty) continue;
      any ??= name;
      final country = (r['country'] as String?)?.toLowerCase();
      if (country == 'usa' || country == 'us') {
        usa = name;
        break;
      }
    }
    return usa ?? any;
  }

  DateTime? _firstReleaseDate(Map<String, dynamic> data) {
    final first = data['first_release'];
    if (first is Map<String, dynamic>) {
      final date = _parseDate(first['date'] as String?);
      if (date != null) return date;
    }
    for (final release in (data['releases'] as List?) ?? const []) {
      if (release is Map<String, dynamic>) {
        final date = _parseDate(release['date'] as String?);
        if (date != null) return date;
      }
    }
    return null;
  }

  DateTime? _parseDate(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final normalized =
        raw.contains('T') ? raw.trim() : raw.trim().replaceFirst(' ', 'T');
    return DateTime.tryParse(normalized)?.toUtc();
  }

  int? _yearFrom(DateTime? value) => value?.year;

  int _uniqueSeasonCount(List<Map<String, dynamic>> episodes) {
    final seasons = <int>{};
    for (final ep in episodes) {
      final season = ep['seasonNumber'] as int?;
      if (season != null && season >= 0) seasons.add(season);
    }
    return seasons.length;
  }

  String _safePathSegment(String input) {
    final cleaned = input
        .replaceAll(RegExp(r'[<>:"/\\|?*]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return cleaned.isEmpty ? 'Unknown' : cleaned;
  }
}
