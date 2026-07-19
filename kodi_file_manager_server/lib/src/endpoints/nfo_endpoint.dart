import 'dart:typed_data';

import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/media/media_repository.dart';
import 'package:kodi_file_manager_server/src/services/tvdb/tvdb_import_service.dart';
import 'package:serverpod/serverpod.dart';

class NfoEndpoint extends Endpoint {
  final _repo = MediaRepository();
  final _tvdb = TvdbImportService();

  /// Scrape a TheTVDB series or movie URL into the database.
  Future<TvdbImportResult> importFromTvdbUrl(Session session, String url) {
    return _tvdb.importFromUrl(session, url);
  }

  Future<ImportResult> importNfo(Session session, String nfoPath) {
    return _repo.importNfo(session, nfoPath);
  }

  /// Import a single NFO from uploaded content (no server disk required).
  Future<ImportResult> importNfoContent(
    Session session,
    String content,
    String fileName,
  ) {
    return _repo.importNfoContent(
      session,
      content: content,
      fileName: fileName,
    );
  }

  /// Bulk import NFO uploads (drag/drop or multi-select). TV shows first.
  Future<ImportBatchResult> importNfoBatch(
    Session session,
    List<NfoUpload> uploads,
  ) {
    return _repo.importNfoBatch(session, uploads);
  }

  Future<List<TvShow>> listTvShows(Session session) {
    return _repo.listTvShows(session);
  }

  Future<TvShow> createBlankTvShow(Session session, String? title) {
    return _repo.createBlankTvShow(session, title: title);
  }

  Future<List<Episode>> listEpisodes(Session session, int tvShowId) {
    return _repo.listEpisodes(session, tvShowId);
  }

  Future<Episode> createBlankEpisode(
    Session session,
    int tvShowId,
    String? title,
    int? season,
    int? episodeNumber,
  ) {
    return _repo.createBlankEpisode(
      session,
      tvShowId: tvShowId,
      title: title,
      season: season,
      episodeNumber: episodeNumber,
    );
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

  Future<Movie> createBlankMovie(Session session, String? title) {
    return _repo.createBlankMovie(session, title: title);
  }

  Future<List<MusicVideo>> listMusicVideos(Session session) {
    return _repo.listMusicVideos(session);
  }

  Future<MusicVideo> createBlankMusicVideo(Session session, String? title) {
    return _repo.createBlankMusicVideo(session, title: title);
  }

  /// Movie IDs that have a downloaded poster/cover image on disk.
  Future<List<int>> listMovieIdsWithPoster(Session session) async {
    final ids = await _repo.movieIdsWithLocalPoster(session);
    return ids.toList()..sort();
  }

  Future<ByteData?> getMoviePosterImage(Session session, int movieId) {
    return _repo.getMoviePosterImage(session, movieId);
  }

  /// Bytes for a specific artwork row (local cache), used by the artwork editor.
  Future<ByteData?> getArtworkImage(Session session, int artworkId) {
    return _repo.getArtworkImage(session, artworkId);
  }

  Future<List<int>> listMusicVideoIdsWithPoster(Session session) async {
    final ids = await _repo.musicVideoIdsWithLocalPoster(session);
    return ids.toList()..sort();
  }

  Future<ByteData?> getMusicVideoPosterImage(
    Session session,
    int musicVideoId,
  ) {
    return _repo.getMusicVideoPosterImage(session, musicVideoId);
  }

  Future<MusicVideoDetail> getMusicVideoDetail(
    Session session,
    int musicVideoId,
  ) {
    return _repo.getMusicVideoDetail(session, musicVideoId);
  }

  Future<MusicVideo> updateMusicVideo(
    Session session,
    MusicVideo musicVideo,
  ) {
    return _repo.updateMusicVideo(session, musicVideo);
  }

  Future<List<Album>> listAlbums(Session session) {
    return _repo.listAlbums(session);
  }

  Future<Album> createBlankAlbum(Session session, String? title) {
    return _repo.createBlankAlbum(session, title: title);
  }

  Future<List<int>> listAlbumIdsWithPoster(Session session) async {
    final ids = await _repo.albumIdsWithLocalPoster(session);
    return ids.toList()..sort();
  }

  Future<ByteData?> getAlbumPosterImage(Session session, int albumId) {
    return _repo.getAlbumPosterImage(session, albumId);
  }

  Future<AlbumDetail> getAlbumDetail(Session session, int albumId) {
    return _repo.getAlbumDetail(session, albumId);
  }

  Future<Album> updateAlbum(Session session, Album album) {
    return _repo.updateAlbum(session, album);
  }

  Future<bool> replaceAlbumArtistCredits(
    Session session,
    int albumId,
    List<AlbumArtistCreditDraft> drafts,
  ) async {
    await _repo.replaceAlbumArtistCredits(
      session,
      albumId: albumId,
      drafts: drafts,
    );
    return true;
  }

  Future<List<Artist>> listArtists(Session session) {
    return _repo.listArtists(session);
  }

  Future<Artist> createBlankArtist(Session session, String? name) {
    return _repo.createBlankArtist(session, name: name);
  }

  Future<List<int>> listArtistIdsWithPoster(Session session) async {
    final ids = await _repo.artistIdsWithLocalPoster(session);
    return ids.toList()..sort();
  }

  Future<ByteData?> getArtistPosterImage(Session session, int artistId) {
    return _repo.getArtistPosterImage(session, artistId);
  }

  Future<ArtistDetail> getArtistDetail(Session session, int artistId) {
    return _repo.getArtistDetail(session, artistId);
  }

  Future<Artist> updateArtist(Session session, Artist artist) {
    return _repo.updateArtist(session, artist);
  }

  /// TV show IDs that have a downloaded poster/cover image on disk.
  Future<List<int>> listTvShowIdsWithPoster(Session session) async {
    final ids = await _repo.tvShowIdsWithLocalPoster(session);
    return ids.toList()..sort();
  }

  Future<ByteData?> getTvShowPosterImage(Session session, int tvShowId) {
    return _repo.getTvShowPosterImage(session, tvShowId);
  }

  /// Episode IDs for a show that have a downloaded thumb/poster on disk.
  Future<List<int>> listEpisodeIdsWithImage(
    Session session,
    int tvShowId,
  ) async {
    final ids = await _repo.episodeIdsWithLocalImage(session, tvShowId);
    return ids.toList()..sort();
  }

  Future<ByteData?> getEpisodeImage(Session session, int episodeId) {
    return _repo.getEpisodeImage(session, episodeId);
  }

  Future<ByteData?> getSeasonPosterImage(
    Session session,
    int tvShowId,
    int season,
  ) {
    return _repo.getSeasonPosterImage(session, tvShowId, season);
  }

  Future<List<int>> listSeasonNumbersWithPoster(
    Session session,
    int tvShowId,
  ) {
    return _repo.listSeasonNumbersWithPoster(session, tvShowId);
  }

  /// Replace the display image by downloading [imageUrl].
  /// For season posters, pass [season] with [mediaKind] = tvShow.
  Future<bool> setMediaImageFromUrl(
    Session session,
    MediaKind mediaKind,
    int mediaId,
    String imageUrl,
    int? season,
  ) async {
    await _repo.setMediaImageFromUrl(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      url: imageUrl,
      season: season,
    );
    return true;
  }

  /// Upload a replacement display image.
  /// For season posters, pass [season] with [mediaKind] = tvShow.
  Future<bool> uploadMediaImage(
    Session session,
    MediaKind mediaKind,
    int mediaId,
    ByteData imageBytes,
    String? fileName,
    String? contentType,
    int? season,
  ) async {
    final bytes = imageBytes.buffer.asUint8List(
      imageBytes.offsetInBytes,
      imageBytes.lengthInBytes,
    );
    await _repo.uploadMediaImage(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      bytes: bytes,
      contentType: contentType,
      fileName: fileName,
      season: season,
    );
    return true;
  }

  Future<MovieDetail> getMovieDetail(Session session, int movieId) {
    return _repo.getMovieDetail(session, movieId);
  }

  Future<Movie> updateMovie(Session session, Movie movie) {
    return _repo.updateMovie(session, movie);
  }

  Future<bool> replaceRatings(
    Session session,
    MediaKind mediaKind,
    int mediaId,
    List<Rating> ratings,
  ) async {
    await _repo.replaceRatings(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      ratings: ratings,
    );
    return true;
  }

  Future<bool> replaceExternalIds(
    Session session,
    MediaKind mediaKind,
    int mediaId,
    List<ExternalId> externalIds,
  ) async {
    await _repo.replaceExternalIds(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      externalIds: externalIds,
    );
    return true;
  }

  Future<bool> replaceNamedSeasons(
    Session session,
    int tvShowId,
    List<NamedSeason> seasons,
  ) async {
    await _repo.replaceNamedSeasons(
      session,
      tvShowId: tvShowId,
      seasons: seasons,
    );
    return true;
  }

  Future<bool> replaceCredits(
    Session session,
    MediaKind mediaKind,
    int mediaId,
    List<CreditDraft> drafts,
  ) async {
    await _repo.replaceCredits(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      drafts: drafts,
    );
    return true;
  }

  Future<bool> replaceArtwork(
    Session session,
    MediaKind mediaKind,
    int mediaId,
    List<Artwork> artwork,
  ) async {
    await _repo.replaceArtwork(
      session,
      mediaKind: mediaKind,
      mediaId: mediaId,
      artwork: artwork,
    );
    return true;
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
