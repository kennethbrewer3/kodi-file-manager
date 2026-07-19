import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/media/media_repository.dart';
import 'package:serverpod/serverpod.dart';

class NfoEndpoint extends Endpoint {
  final _repo = MediaRepository();

  Future<ImportResult> importNfo(Session session, String nfoPath) {
    return _repo.importNfo(session, nfoPath);
  }

  Future<List<TvShow>> listTvShows(Session session) {
    return _repo.listTvShows(session);
  }

  Future<List<Episode>> listEpisodes(Session session, int tvShowId) {
    return _repo.listEpisodes(session, tvShowId);
  }

  Future<TvShowDetail> getTvShowDetail(Session session, int tvShowId) {
    return _repo.getTvShowDetail(session, tvShowId);
  }

  Future<EpisodeDetail> getEpisodeDetail(Session session, int episodeId) {
    return _repo.getEpisodeDetail(session, episodeId);
  }

  Future<TvShow> updateTvShow(Session session, TvShow tvShow) {
    return _repo.updateTvShow(session, tvShow);
  }

  Future<Episode> updateEpisode(Session session, Episode episode) {
    return _repo.updateEpisode(session, episode);
  }

  Future<List<Movie>> listMovies(Session session) {
    return _repo.listMovies(session);
  }

  Future<MovieDetail> getMovieDetail(Session session, int movieId) {
    return _repo.getMovieDetail(session, movieId);
  }

  Future<Movie> updateMovie(Session session, Movie movie) {
    return _repo.updateMovie(session, movie);
  }

  Future<String> exportNfo(
    Session session,
    MediaKind mediaKind,
    int mediaId,
  ) {
    return _repo.exportNfo(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
    );
  }

  Future<String> restoreNfo(
    Session session,
    MediaKind mediaKind,
    int mediaId,
    bool preferOriginal,
  ) {
    return _repo.restoreNfo(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      preferOriginal: preferOriginal,
    );
  }

  Future<String> previewNfoXml(
    Session session,
    MediaKind mediaKind,
    int mediaId,
  ) {
    return _repo.buildNfoXml(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
    );
  }

  Future<List<Person>> searchPeople(Session session, String query) {
    return _repo.searchPeople(session, query);
  }
}
