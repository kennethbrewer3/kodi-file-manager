import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/media/media_repository.dart';
import 'package:kodi_file_manager_server/src/services/person/person_image_service.dart';
import 'package:kodi_file_manager_server/src/web/rest/rest_json.dart';
import 'package:serverpod/serverpod.dart';

/// Public REST API under `/api/v1/*` for Kodi addons and other HTTP clients.
///
/// Served by Relic on the webServer port (8082 by default).
/// Optional auth: set `REST_API_KEY` and send `X-Api-Key` (or `?api_key=`).
class RestApiRoute extends Route {
  RestApiRoute({
    MediaRepository? mediaRepository,
    PersonImageService? personImages,
  })  : _repo = mediaRepository ?? MediaRepository(),
        _personImages = personImages ?? PersonImageService();

  final MediaRepository _repo;
  final PersonImageService _personImages;

  @override
  void setHeaders(HttpHeaders headers) {
    headers.contentType = ContentType('application', 'json', charset: 'utf-8');
    headers.set('Access-Control-Allow-Origin', '*');
    headers.set('Access-Control-Allow-Headers', 'Content-Type, X-Api-Key');
    headers.set('Access-Control-Allow-Methods', 'GET, OPTIONS');
  }

  @override
  Future<bool> handleCall(Session session, HttpRequest request) async {
    if (request.method == 'OPTIONS') {
      request.response.statusCode = HttpStatus.noContent;
      return true;
    }

    if (request.method != 'GET') {
      return _error(request, HttpStatus.methodNotAllowed, 'Use GET');
    }

    final parts = request.uri.pathSegments
        .where((s) => s.isNotEmpty)
        .toList(growable: false);

    // Expect: api / v1 / ...
    if (parts.length < 2 || parts[0] != 'api' || parts[1] != 'v1') {
      return _error(request, HttpStatus.notFound, 'Not found');
    }

    // Health is always public (also available at GET /health).
    final isHealth = parts.length == 3 && parts[2] == 'health';
    if (!isHealth && !_authorized(request)) {
      return _error(
        request,
        HttpStatus.unauthorized,
        'Invalid or missing API key',
      );
    }

    try {
      if (parts.length == 2) {
        return _json(request, _index());
      }

      final resource = parts[2];
      switch (resource) {
        case 'movies':
          return _handleMovies(session, request, parts.skip(3).toList());
        case 'tvshows':
          return _handleTvShows(session, request, parts.skip(3).toList());
        case 'episodes':
          return _handleEpisodes(session, request, parts.skip(3).toList());
        case 'music-videos':
          return _handleMusicVideos(session, request, parts.skip(3).toList());
        case 'albums':
          return _handleAlbums(session, request, parts.skip(3).toList());
        case 'artists':
          return _handleArtists(session, request, parts.skip(3).toList());
        case 'people':
          return _handlePeople(session, request, parts.skip(3).toList());
        case 'health':
          return _health(session, request);
        default:
          return _error(request, HttpStatus.notFound, 'Unknown resource: $resource');
      }
    } on AppException catch (e) {
      final notFound = e.message.toLowerCase().contains('not found');
      return _error(
        request,
        notFound ? HttpStatus.notFound : HttpStatus.badRequest,
        e.message,
        details: e.details,
      );
    } catch (e) {
      return _error(request, HttpStatus.internalServerError, '$e');
    }
  }

  bool _authorized(HttpRequest request) {
    final expected = Platform.environment['REST_API_KEY']?.trim() ?? '';
    if (expected.isEmpty) return true;
    final header = request.headers.value('x-api-key')?.trim();
    final query = request.uri.queryParameters['api_key']?.trim();
    final provided = (header != null && header.isNotEmpty) ? header : query;
    return provided == expected;
  }

  Future<bool> _health(Session session, HttpRequest request) async {
    final started = DateTime.now().toUtc();
    try {
      await session.db.unsafeQuery('SELECT 1');
      return _json(request, {
        'status': 'ok',
        'time': started.toIso8601String(),
        'database': 'up',
      });
    } catch (e) {
      return _error(
        request,
        HttpStatus.serviceUnavailable,
        'Database unavailable',
        details: '$e',
      );
    }
  }

  Map<String, dynamic> _index() => {
        'name': 'kodi_file_manager',
        'version': 'v1',
        'description':
            'REST API for local Kodi metadata. Base URL uses the webServer port (default 8082).',
        'auth':
            'Optional. If REST_API_KEY is set, send header X-Api-Key or query api_key.',
        'endpoints': [
          'GET /health',
          'GET /api/v1/health',
          'GET /api/v1/movies',
          'GET /api/v1/movies/{id}',
          'GET /api/v1/movies/{id}/poster',
          'GET /api/v1/movies/{id}/nfo',
          'GET /api/v1/tvshows',
          'GET /api/v1/tvshows/{id}',
          'GET /api/v1/tvshows/{id}/episodes',
          'GET /api/v1/tvshows/{id}/poster',
          'GET /api/v1/tvshows/{id}/seasons/{n}/poster',
          'GET /api/v1/tvshows/{id}/nfo',
          'GET /api/v1/episodes/{id}',
          'GET /api/v1/episodes/{id}/image',
          'GET /api/v1/episodes/{id}/nfo',
          'GET /api/v1/music-videos',
          'GET /api/v1/music-videos/{id}',
          'GET /api/v1/music-videos/{id}/poster',
          'GET /api/v1/music-videos/{id}/nfo',
          'GET /api/v1/albums',
          'GET /api/v1/albums/{id}',
          'GET /api/v1/albums/{id}/poster',
          'GET /api/v1/albums/{id}/nfo',
          'GET /api/v1/artists',
          'GET /api/v1/artists/{id}',
          'GET /api/v1/artists/{id}/poster',
          'GET /api/v1/artists/{id}/nfo',
          'GET /api/v1/people',
          'GET /api/v1/people?q=name',
          'GET /api/v1/people/{id}',
          'GET /api/v1/people/{id}/image',
        ],
      };

  Future<bool> _handleMovies(
    Session session,
    HttpRequest request,
    List<String> rest,
  ) async {
    if (rest.isEmpty) {
      final movies = await _repo.listMovies(session);
      return _json(request, {
        'items': movies.map(RestJson.movieSummary).toList(),
        'count': movies.length,
      });
    }
    final id = int.tryParse(rest[0]);
    if (id == null) {
      return _error(request, HttpStatus.badRequest, 'Invalid movie id');
    }
    if (rest.length == 1) {
      final detail = await _repo.getMovieDetail(session, id);
      return _json(request, RestJson.movieDetail(detail));
    }
    if (rest.length == 2 && rest[1] == 'poster') {
      return _bytes(
        request,
        await _repo.getMoviePosterImage(session, id),
        fallbackType: 'image/jpeg',
      );
    }
    if (rest.length == 2 && rest[1] == 'nfo') {
      return _xml(
        request,
        await _repo.buildNfoXml(
          session,
          mediaKind: MediaKind.movie,
          mediaId: id,
        ),
      );
    }
    return _error(request, HttpStatus.notFound, 'Not found');
  }

  Future<bool> _handleTvShows(
    Session session,
    HttpRequest request,
    List<String> rest,
  ) async {
    if (rest.isEmpty) {
      final shows = await _repo.listTvShows(session);
      return _json(request, {
        'items': shows.map(RestJson.tvShowSummary).toList(),
        'count': shows.length,
      });
    }
    final id = int.tryParse(rest[0]);
    if (id == null) {
      return _error(request, HttpStatus.badRequest, 'Invalid tvshow id');
    }
    if (rest.length == 1) {
      final detail = await _repo.getTvShowDetail(session, id);
      return _json(request, RestJson.tvShowDetail(detail));
    }
    if (rest.length == 2 && rest[1] == 'episodes') {
      final episodes = await _repo.listEpisodes(session, id);
      return _json(request, {
        'items': episodes.map(RestJson.episodeSummary).toList(),
        'count': episodes.length,
      });
    }
    if (rest.length == 2 && rest[1] == 'poster') {
      return _bytes(
        request,
        await _repo.getTvShowPosterImage(session, id),
        fallbackType: 'image/jpeg',
      );
    }
    if (rest.length == 2 && rest[1] == 'nfo') {
      return _xml(
        request,
        await _repo.buildNfoXml(
          session,
          mediaKind: MediaKind.tvShow,
          mediaId: id,
        ),
      );
    }
    if (rest.length == 4 && rest[1] == 'seasons' && rest[3] == 'poster') {
      final season = int.tryParse(rest[2]);
      if (season == null) {
        return _error(request, HttpStatus.badRequest, 'Invalid season');
      }
      return _bytes(
        request,
        await _repo.getSeasonPosterImage(session, id, season),
        fallbackType: 'image/jpeg',
      );
    }
    return _error(request, HttpStatus.notFound, 'Not found');
  }

  Future<bool> _handleEpisodes(
    Session session,
    HttpRequest request,
    List<String> rest,
  ) async {
    if (rest.isEmpty) {
      return _error(
        request,
        HttpStatus.badRequest,
        'List episodes via /api/v1/tvshows/{id}/episodes',
      );
    }
    final id = int.tryParse(rest[0]);
    if (id == null) {
      return _error(request, HttpStatus.badRequest, 'Invalid episode id');
    }
    if (rest.length == 1) {
      final detail = await _repo.getEpisodeDetail(session, id);
      return _json(request, RestJson.episodeDetail(detail));
    }
    if (rest.length == 2 && rest[1] == 'image') {
      return _bytes(
        request,
        await _repo.getEpisodeImage(session, id),
        fallbackType: 'image/jpeg',
      );
    }
    if (rest.length == 2 && rest[1] == 'nfo') {
      return _xml(
        request,
        await _repo.buildNfoXml(
          session,
          mediaKind: MediaKind.episode,
          mediaId: id,
        ),
      );
    }
    return _error(request, HttpStatus.notFound, 'Not found');
  }

  Future<bool> _handleMusicVideos(
    Session session,
    HttpRequest request,
    List<String> rest,
  ) async {
    if (rest.isEmpty) {
      final items = await _repo.listMusicVideos(session);
      return _json(request, {
        'items': items.map(RestJson.musicVideoSummary).toList(),
        'count': items.length,
      });
    }
    final id = int.tryParse(rest[0]);
    if (id == null) {
      return _error(request, HttpStatus.badRequest, 'Invalid music video id');
    }
    if (rest.length == 1) {
      final detail = await _repo.getMusicVideoDetail(session, id);
      return _json(request, RestJson.musicVideoDetail(detail));
    }
    if (rest.length == 2 && rest[1] == 'poster') {
      return _bytes(
        request,
        await _repo.getMusicVideoPosterImage(session, id),
        fallbackType: 'image/jpeg',
      );
    }
    if (rest.length == 2 && rest[1] == 'nfo') {
      return _xml(
        request,
        await _repo.buildNfoXml(
          session,
          mediaKind: MediaKind.musicVideo,
          mediaId: id,
        ),
      );
    }
    return _error(request, HttpStatus.notFound, 'Not found');
  }

  Future<bool> _handleAlbums(
    Session session,
    HttpRequest request,
    List<String> rest,
  ) async {
    if (rest.isEmpty) {
      final items = await _repo.listAlbums(session);
      return _json(request, {
        'items': items.map(RestJson.albumSummary).toList(),
        'count': items.length,
      });
    }
    final id = int.tryParse(rest[0]);
    if (id == null) {
      return _error(request, HttpStatus.badRequest, 'Invalid album id');
    }
    if (rest.length == 1) {
      final detail = await _repo.getAlbumDetail(session, id);
      return _json(request, RestJson.albumDetail(detail));
    }
    if (rest.length == 2 && rest[1] == 'poster') {
      return _bytes(
        request,
        await _repo.getAlbumPosterImage(session, id),
        fallbackType: 'image/jpeg',
      );
    }
    if (rest.length == 2 && rest[1] == 'nfo') {
      return _xml(
        request,
        await _repo.buildNfoXml(
          session,
          mediaKind: MediaKind.album,
          mediaId: id,
        ),
      );
    }
    return _error(request, HttpStatus.notFound, 'Not found');
  }

  Future<bool> _handleArtists(
    Session session,
    HttpRequest request,
    List<String> rest,
  ) async {
    if (rest.isEmpty) {
      final items = await _repo.listArtists(session);
      return _json(request, {
        'items': items.map(RestJson.artistSummary).toList(),
        'count': items.length,
      });
    }
    final id = int.tryParse(rest[0]);
    if (id == null) {
      return _error(request, HttpStatus.badRequest, 'Invalid artist id');
    }
    if (rest.length == 1) {
      final detail = await _repo.getArtistDetail(session, id);
      return _json(request, RestJson.artistDetail(detail));
    }
    if (rest.length == 2 && rest[1] == 'poster') {
      return _bytes(
        request,
        await _repo.getArtistPosterImage(session, id),
        fallbackType: 'image/jpeg',
      );
    }
    if (rest.length == 2 && rest[1] == 'nfo') {
      return _xml(
        request,
        await _repo.buildNfoXml(
          session,
          mediaKind: MediaKind.artist,
          mediaId: id,
        ),
      );
    }
    return _error(request, HttpStatus.notFound, 'Not found');
  }

  Future<bool> _handlePeople(
    Session session,
    HttpRequest request,
    List<String> rest,
  ) async {
    if (rest.isEmpty) {
      final q = (request.uri.queryParameters['q'] ?? '').trim();
      final people = q.isEmpty
          ? await Person.db.find(session, orderBy: (t) => t.name, limit: 200)
          : await Person.db.find(
              session,
              where: (t) => t.name.ilike('%$q%'),
              orderBy: (t) => t.name,
              limit: 200,
            );
      return _json(request, {
        'items': people.map(RestJson.personSummary).toList(),
        'count': people.length,
      });
    }
    final id = int.tryParse(rest[0]);
    if (id == null) {
      return _error(request, HttpStatus.badRequest, 'Invalid person id');
    }
    final person = await Person.db.findById(session, id);
    if (person == null) {
      return _error(request, HttpStatus.notFound, 'Person not found');
    }
    if (rest.length == 1) {
      return _json(request, {
        ...RestJson.personSummary(person),
        'thumb': person.thumb,
      });
    }
    if (rest.length == 2 && rest[1] == 'image') {
      return _bytes(
        request,
        await _personImages.readImageBytes(person),
        fallbackType: person.imageContentType ?? 'image/jpeg',
      );
    }
    return _error(request, HttpStatus.notFound, 'Not found');
  }

  Future<bool> _json(HttpRequest request, Object body) async {
    request.response.statusCode = HttpStatus.ok;
    request.response.headers.contentType =
        ContentType('application', 'json', charset: 'utf-8');
    request.response.write(
      const JsonEncoder.withIndent('  ').convert(body),
    );
    return true;
  }

  Future<bool> _xml(HttpRequest request, String xml) async {
    request.response.statusCode = HttpStatus.ok;
    request.response.headers.contentType =
        ContentType('application', 'xml', charset: 'utf-8');
    request.response.write(xml);
    return true;
  }

  Future<bool> _bytes(
    HttpRequest request,
    ByteData? data, {
    required String fallbackType,
  }) async {
    if (data == null || data.lengthInBytes == 0) {
      return _error(request, HttpStatus.notFound, 'Image not available');
    }
    final bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    request.response.statusCode = HttpStatus.ok;
    try {
      request.response.headers.contentType = ContentType.parse(fallbackType);
    } catch (_) {
      request.response.headers.contentType = ContentType('image', 'jpeg');
    }
    request.response.headers.contentLength = bytes.length;
    request.response.add(bytes);
    return true;
  }

  Future<bool> _error(
    HttpRequest request,
    int status,
    String message, {
    String? details,
  }) async {
    request.response.statusCode = status;
    request.response.headers.contentType =
        ContentType('application', 'json', charset: 'utf-8');
    request.response.write(
      jsonEncode({
        'error': message,
        if (details != null) 'details': details,
      }),
    );
    return true;
  }
}
