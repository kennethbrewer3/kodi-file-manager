import 'dart:io';

import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/library/library_path_service.dart';
import 'package:kodi_file_manager_server/src/services/nfo/nfo_parser.dart';
import 'package:kodi_file_manager_server/src/services/nfo/nfo_writer.dart';
import 'package:kodi_file_manager_server/src/services/nfo/parsed_nfo.dart';
import 'package:kodi_file_manager_server/src/services/srt/srt_service.dart';
import 'package:path/path.dart' as p;
import 'package:serverpod/serverpod.dart';

class MediaRepository {
  MediaRepository({
    NfoParser? nfoParser,
    NfoWriter? nfoWriter,
    SrtService? srtService,
    LibraryPathService? libraryPathService,
  })  : _nfoParser = nfoParser ?? NfoParser(),
        _nfoWriter = nfoWriter ?? NfoWriter(),
        _srtService = srtService ?? SrtService(),
        _library = libraryPathService ?? LibraryPathService();

  final NfoParser _nfoParser;
  final NfoWriter _nfoWriter;
  final SrtService _srtService;
  final LibraryPathService _library;

  Future<ImportResult> importNfo(Session session, String nfoPath) async {
    final xml = await _library.readTextFile(session, nfoPath);
    final rootType = _nfoParser.detectRootType(xml);

    switch (rootType) {
      case 'tvshow':
        return _importTvShow(session, nfoPath, xml);
      case 'episodedetails':
        return _importEpisode(session, nfoPath, xml);
      case 'movie':
        return _importMovie(session, nfoPath, xml);
      default:
        throw AppException(message: 'Unsupported NFO type', details: rootType);
    }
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
      originalTitle: parsed.originalTitle,
      showTitle: parsed.showTitle,
      plot: parsed.plot,
      outline: parsed.outline,
      tagline: parsed.tagline,
      mpaa: parsed.mpaa,
      studio: parsed.studio,
      genres: parsed.genres,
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
      showTitle: parsed.showTitle,
      plot: parsed.plot,
      outline: parsed.outline,
      tagline: parsed.tagline,
      mpaa: parsed.mpaa,
      studio: parsed.studio,
      genres: parsed.genres,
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
      artwork: parsed.artwork,
      externalIds: parsed.externalIds,
      credits: parsed.credits,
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
    if (existing != null) {
      if (thumb != null && thumb.isNotEmpty && existing.thumb != thumb) {
        existing.thumb = thumb;
        existing.updatedAt = now;
        return Person.db.updateRow(session, existing);
      }
      return existing;
    }

    return Person.db.insertRow(
      session,
      Person(
        name: name,
        thumb: thumb,
        createdAt: now,
        updatedAt: now,
      ),
    );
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
      originalTitle: parsed.originalTitle,
      plot: parsed.plot,
      outline: parsed.outline,
      tagline: parsed.tagline,
      mpaa: parsed.mpaa,
      studio: parsed.studio,
      genres: parsed.genres,
      countries: parsed.countries,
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
    final cues = _srtService.parse(content);
    final now = DateTime.now().toUtc();
    final resolvedEpisodeId =
        episodeId ?? await _guessEpisodeIdForSrt(session, srtPath);
    final resolvedMovieId =
        movieId ?? await _guessMovieIdForSrt(session, srtPath);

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
              language: language,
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
              ..language = language ?? existing.language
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

    await SubtitleCue.db.deleteWhere(
      session,
      where: (t) => t.trackId.equals(trackId),
    );

    final saved = <SubtitleCue>[];
    for (final cue in cues) {
      saved.add(
        await SubtitleCue.db.insertRow(
          session,
          SubtitleCue(
            trackId: trackId,
            index: cue.index,
            startMs: cue.startMs,
            endMs: cue.endMs,
            text: cue.text,
          ),
        ),
      );
    }

    track.updatedAt = DateTime.now().toUtc();
    await SubtitleTrack.db.updateRow(session, track);
    return SubtitleTrackDetail(track: track, cues: saved);
  }

  Future<String> exportSrt(Session session, int trackId) async {
    final detail = await getSubtitleTrack(session, trackId);
    final content = _srtService.write(detail.cues);
    await _library.writeTextFile(session, detail.track.filePath, content);
    return detail.track.filePath;
  }

  Future<int?> _guessEpisodeIdForSrt(Session session, String srtPath) async {
    final stem = p.basenameWithoutExtension(srtPath);
    // Strip common language suffixes: show.S01E01.en.srt
    final candidates = <String>{
      stem,
      stem.replaceAll(RegExp(r'\.[a-z]{2,3}$', caseSensitive: false), ''),
    };

    for (final candidate in candidates) {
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
    final stem = p.basenameWithoutExtension(srtPath);
    final candidates = <String>{
      stem,
      stem.replaceAll(RegExp(r'\.[a-z]{2,3}$', caseSensitive: false), ''),
    };

    for (final candidate in candidates) {
      final nfoPath = p.join(p.dirname(srtPath), '$candidate.nfo');
      final movie = await Movie.db.findFirstRow(
        session,
        where: (t) => t.nfoPath.equals(nfoPath),
      );
      if (movie != null) return movie.id;
    }
    return null;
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
