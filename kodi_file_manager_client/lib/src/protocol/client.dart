/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'dart:async' as _i2;
import 'package:kodi_file_manager_client/src/protocol/clear_database_result.dart'
    as _i3;
import 'package:kodi_file_manager_client/src/protocol/library_root.dart' as _i4;
import 'package:kodi_file_manager_client/src/protocol/file_entry.dart' as _i5;
import 'package:kodi_file_manager_client/src/protocol/tvdb_import_result.dart'
    as _i6;
import 'package:kodi_file_manager_client/src/protocol/import_result.dart'
    as _i7;
import 'package:kodi_file_manager_client/src/protocol/import_batch_result.dart'
    as _i8;
import 'package:kodi_file_manager_client/src/protocol/nfo_upload.dart' as _i9;
import 'package:kodi_file_manager_client/src/protocol/tv_show.dart' as _i10;
import 'package:kodi_file_manager_client/src/protocol/episode.dart' as _i11;
import 'package:kodi_file_manager_client/src/protocol/tv_show_detail.dart'
    as _i12;
import 'package:kodi_file_manager_client/src/protocol/episode_detail.dart'
    as _i13;
import 'package:kodi_file_manager_client/src/protocol/movie.dart' as _i14;
import 'package:kodi_file_manager_client/src/protocol/music_video.dart' as _i15;
import 'dart:typed_data' as _i16;
import 'package:kodi_file_manager_client/src/protocol/music_video_detail.dart'
    as _i17;
import 'package:kodi_file_manager_client/src/protocol/album.dart' as _i18;
import 'package:kodi_file_manager_client/src/protocol/album_detail.dart'
    as _i19;
import 'package:kodi_file_manager_client/src/protocol/album_artist_credit_draft.dart'
    as _i20;
import 'package:kodi_file_manager_client/src/protocol/artist.dart' as _i21;
import 'package:kodi_file_manager_client/src/protocol/artist_detail.dart'
    as _i22;
import 'package:kodi_file_manager_client/src/protocol/media_kind.dart' as _i23;
import 'package:kodi_file_manager_client/src/protocol/movie_detail.dart'
    as _i24;
import 'package:kodi_file_manager_client/src/protocol/rating.dart' as _i25;
import 'package:kodi_file_manager_client/src/protocol/external_id.dart' as _i26;
import 'package:kodi_file_manager_client/src/protocol/named_season.dart'
    as _i27;
import 'package:kodi_file_manager_client/src/protocol/credit_draft.dart'
    as _i28;
import 'package:kodi_file_manager_client/src/protocol/artwork.dart' as _i29;
import 'package:kodi_file_manager_client/src/protocol/person.dart' as _i30;
import 'package:kodi_file_manager_client/src/protocol/person_detail.dart'
    as _i31;
import 'package:kodi_file_manager_client/src/protocol/subtitle_track_detail.dart'
    as _i32;
import 'package:kodi_file_manager_client/src/protocol/srt_upload.dart' as _i33;
import 'package:kodi_file_manager_client/src/protocol/subtitle_cue.dart'
    as _i34;
import 'protocol.dart' as _i35;

/// {@category Endpoint}
class EndpointAdmin extends _i1.EndpointRef {
  EndpointAdmin(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  /// Clears all application media/library data for a clean import test.
  _i2.Future<_i3.ClearDatabaseResult> clearAllData() =>
      caller.callServerEndpoint<_i3.ClearDatabaseResult>(
        'admin',
        'clearAllData',
        {},
      );
}

/// {@category Endpoint}
class EndpointExample extends _i1.EndpointRef {
  EndpointExample(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'example';

  _i2.Future<String> hello(String name) => caller.callServerEndpoint<String>(
        'example',
        'hello',
        {'name': name},
      );
}

/// {@category Endpoint}
class EndpointLibrary extends _i1.EndpointRef {
  EndpointLibrary(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'library';

  _i2.Future<List<_i4.LibraryRoot>> listRoots() =>
      caller.callServerEndpoint<List<_i4.LibraryRoot>>(
        'library',
        'listRoots',
        {},
      );

  _i2.Future<_i4.LibraryRoot> addRoot(
    String name,
    String path,
    String? label,
  ) =>
      caller.callServerEndpoint<_i4.LibraryRoot>(
        'library',
        'addRoot',
        {
          'name': name,
          'path': path,
          'label': label,
        },
      );

  _i2.Future<List<_i5.FileEntry>> listDirectory(String directoryPath) =>
      caller.callServerEndpoint<List<_i5.FileEntry>>(
        'library',
        'listDirectory',
        {'directoryPath': directoryPath},
      );

  _i2.Future<String> readTextFile(String filePath) =>
      caller.callServerEndpoint<String>(
        'library',
        'readTextFile',
        {'filePath': filePath},
      );

  _i2.Future<bool> writeTextFile(
    String filePath,
    String content,
  ) =>
      caller.callServerEndpoint<bool>(
        'library',
        'writeTextFile',
        {
          'filePath': filePath,
          'content': content,
        },
      );
}

/// {@category Endpoint}
class EndpointNfo extends _i1.EndpointRef {
  EndpointNfo(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'nfo';

  /// Scrape a TheTVDB series or movie URL into the database.
  _i2.Future<_i6.TvdbImportResult> importFromTvdbUrl(String url) =>
      caller.callServerEndpoint<_i6.TvdbImportResult>(
        'nfo',
        'importFromTvdbUrl',
        {'url': url},
      );

  _i2.Future<_i7.ImportResult> importNfo(String nfoPath) =>
      caller.callServerEndpoint<_i7.ImportResult>(
        'nfo',
        'importNfo',
        {'nfoPath': nfoPath},
      );

  /// Import a single NFO from uploaded content (no server disk required).
  _i2.Future<_i7.ImportResult> importNfoContent(
    String content,
    String fileName,
  ) =>
      caller.callServerEndpoint<_i7.ImportResult>(
        'nfo',
        'importNfoContent',
        {
          'content': content,
          'fileName': fileName,
        },
      );

  /// Bulk import NFO uploads (drag/drop or multi-select). TV shows first.
  _i2.Future<_i8.ImportBatchResult> importNfoBatch(
          List<_i9.NfoUpload> uploads) =>
      caller.callServerEndpoint<_i8.ImportBatchResult>(
        'nfo',
        'importNfoBatch',
        {'uploads': uploads},
      );

  _i2.Future<List<_i10.TvShow>> listTvShows() =>
      caller.callServerEndpoint<List<_i10.TvShow>>(
        'nfo',
        'listTvShows',
        {},
      );

  _i2.Future<_i10.TvShow> createBlankTvShow(String? title) =>
      caller.callServerEndpoint<_i10.TvShow>(
        'nfo',
        'createBlankTvShow',
        {'title': title},
      );

  _i2.Future<List<_i11.Episode>> listEpisodes(int tvShowId) =>
      caller.callServerEndpoint<List<_i11.Episode>>(
        'nfo',
        'listEpisodes',
        {'tvShowId': tvShowId},
      );

  _i2.Future<_i11.Episode> createBlankEpisode(
    int tvShowId,
    String? title,
    int? season,
    int? episodeNumber,
  ) =>
      caller.callServerEndpoint<_i11.Episode>(
        'nfo',
        'createBlankEpisode',
        {
          'tvShowId': tvShowId,
          'title': title,
          'season': season,
          'episodeNumber': episodeNumber,
        },
      );

  _i2.Future<_i12.TvShowDetail> getTvShowDetail(int tvShowId) =>
      caller.callServerEndpoint<_i12.TvShowDetail>(
        'nfo',
        'getTvShowDetail',
        {'tvShowId': tvShowId},
      );

  _i2.Future<_i13.EpisodeDetail> getEpisodeDetail(int episodeId) =>
      caller.callServerEndpoint<_i13.EpisodeDetail>(
        'nfo',
        'getEpisodeDetail',
        {'episodeId': episodeId},
      );

  _i2.Future<_i10.TvShow> updateTvShow(_i10.TvShow tvShow) =>
      caller.callServerEndpoint<_i10.TvShow>(
        'nfo',
        'updateTvShow',
        {'tvShow': tvShow},
      );

  _i2.Future<_i11.Episode> updateEpisode(_i11.Episode episode) =>
      caller.callServerEndpoint<_i11.Episode>(
        'nfo',
        'updateEpisode',
        {'episode': episode},
      );

  _i2.Future<List<_i14.Movie>> listMovies() =>
      caller.callServerEndpoint<List<_i14.Movie>>(
        'nfo',
        'listMovies',
        {},
      );

  _i2.Future<_i14.Movie> createBlankMovie(String? title) =>
      caller.callServerEndpoint<_i14.Movie>(
        'nfo',
        'createBlankMovie',
        {'title': title},
      );

  _i2.Future<List<_i15.MusicVideo>> listMusicVideos() =>
      caller.callServerEndpoint<List<_i15.MusicVideo>>(
        'nfo',
        'listMusicVideos',
        {},
      );

  _i2.Future<_i15.MusicVideo> createBlankMusicVideo(String? title) =>
      caller.callServerEndpoint<_i15.MusicVideo>(
        'nfo',
        'createBlankMusicVideo',
        {'title': title},
      );

  /// Movie IDs that have a downloaded poster/cover image on disk.
  _i2.Future<List<int>> listMovieIdsWithPoster() =>
      caller.callServerEndpoint<List<int>>(
        'nfo',
        'listMovieIdsWithPoster',
        {},
      );

  _i2.Future<_i16.ByteData?> getMoviePosterImage(int movieId) =>
      caller.callServerEndpoint<_i16.ByteData?>(
        'nfo',
        'getMoviePosterImage',
        {'movieId': movieId},
      );

  /// Bytes for a specific artwork row (local cache), used by the artwork editor.
  _i2.Future<_i16.ByteData?> getArtworkImage(int artworkId) =>
      caller.callServerEndpoint<_i16.ByteData?>(
        'nfo',
        'getArtworkImage',
        {'artworkId': artworkId},
      );

  _i2.Future<List<int>> listMusicVideoIdsWithPoster() =>
      caller.callServerEndpoint<List<int>>(
        'nfo',
        'listMusicVideoIdsWithPoster',
        {},
      );

  _i2.Future<_i16.ByteData?> getMusicVideoPosterImage(int musicVideoId) =>
      caller.callServerEndpoint<_i16.ByteData?>(
        'nfo',
        'getMusicVideoPosterImage',
        {'musicVideoId': musicVideoId},
      );

  _i2.Future<_i17.MusicVideoDetail> getMusicVideoDetail(int musicVideoId) =>
      caller.callServerEndpoint<_i17.MusicVideoDetail>(
        'nfo',
        'getMusicVideoDetail',
        {'musicVideoId': musicVideoId},
      );

  _i2.Future<_i15.MusicVideo> updateMusicVideo(_i15.MusicVideo musicVideo) =>
      caller.callServerEndpoint<_i15.MusicVideo>(
        'nfo',
        'updateMusicVideo',
        {'musicVideo': musicVideo},
      );

  _i2.Future<List<_i18.Album>> listAlbums() =>
      caller.callServerEndpoint<List<_i18.Album>>(
        'nfo',
        'listAlbums',
        {},
      );

  _i2.Future<_i18.Album> createBlankAlbum(String? title) =>
      caller.callServerEndpoint<_i18.Album>(
        'nfo',
        'createBlankAlbum',
        {'title': title},
      );

  _i2.Future<List<int>> listAlbumIdsWithPoster() =>
      caller.callServerEndpoint<List<int>>(
        'nfo',
        'listAlbumIdsWithPoster',
        {},
      );

  _i2.Future<_i16.ByteData?> getAlbumPosterImage(int albumId) =>
      caller.callServerEndpoint<_i16.ByteData?>(
        'nfo',
        'getAlbumPosterImage',
        {'albumId': albumId},
      );

  _i2.Future<_i19.AlbumDetail> getAlbumDetail(int albumId) =>
      caller.callServerEndpoint<_i19.AlbumDetail>(
        'nfo',
        'getAlbumDetail',
        {'albumId': albumId},
      );

  _i2.Future<_i18.Album> updateAlbum(_i18.Album album) =>
      caller.callServerEndpoint<_i18.Album>(
        'nfo',
        'updateAlbum',
        {'album': album},
      );

  _i2.Future<bool> replaceAlbumArtistCredits(
    int albumId,
    List<_i20.AlbumArtistCreditDraft> drafts,
  ) =>
      caller.callServerEndpoint<bool>(
        'nfo',
        'replaceAlbumArtistCredits',
        {
          'albumId': albumId,
          'drafts': drafts,
        },
      );

  _i2.Future<List<_i21.Artist>> listArtists() =>
      caller.callServerEndpoint<List<_i21.Artist>>(
        'nfo',
        'listArtists',
        {},
      );

  _i2.Future<_i21.Artist> createBlankArtist(String? name) =>
      caller.callServerEndpoint<_i21.Artist>(
        'nfo',
        'createBlankArtist',
        {'name': name},
      );

  _i2.Future<List<int>> listArtistIdsWithPoster() =>
      caller.callServerEndpoint<List<int>>(
        'nfo',
        'listArtistIdsWithPoster',
        {},
      );

  _i2.Future<_i16.ByteData?> getArtistPosterImage(int artistId) =>
      caller.callServerEndpoint<_i16.ByteData?>(
        'nfo',
        'getArtistPosterImage',
        {'artistId': artistId},
      );

  _i2.Future<_i22.ArtistDetail> getArtistDetail(int artistId) =>
      caller.callServerEndpoint<_i22.ArtistDetail>(
        'nfo',
        'getArtistDetail',
        {'artistId': artistId},
      );

  _i2.Future<_i21.Artist> updateArtist(_i21.Artist artist) =>
      caller.callServerEndpoint<_i21.Artist>(
        'nfo',
        'updateArtist',
        {'artist': artist},
      );

  /// TV show IDs that have a downloaded poster/cover image on disk.
  _i2.Future<List<int>> listTvShowIdsWithPoster() =>
      caller.callServerEndpoint<List<int>>(
        'nfo',
        'listTvShowIdsWithPoster',
        {},
      );

  _i2.Future<_i16.ByteData?> getTvShowPosterImage(int tvShowId) =>
      caller.callServerEndpoint<_i16.ByteData?>(
        'nfo',
        'getTvShowPosterImage',
        {'tvShowId': tvShowId},
      );

  /// Episode IDs for a show that have a downloaded thumb/poster on disk.
  _i2.Future<List<int>> listEpisodeIdsWithImage(int tvShowId) =>
      caller.callServerEndpoint<List<int>>(
        'nfo',
        'listEpisodeIdsWithImage',
        {'tvShowId': tvShowId},
      );

  _i2.Future<_i16.ByteData?> getEpisodeImage(int episodeId) =>
      caller.callServerEndpoint<_i16.ByteData?>(
        'nfo',
        'getEpisodeImage',
        {'episodeId': episodeId},
      );

  _i2.Future<_i16.ByteData?> getSeasonPosterImage(
    int tvShowId,
    int season,
  ) =>
      caller.callServerEndpoint<_i16.ByteData?>(
        'nfo',
        'getSeasonPosterImage',
        {
          'tvShowId': tvShowId,
          'season': season,
        },
      );

  _i2.Future<List<int>> listSeasonNumbersWithPoster(int tvShowId) =>
      caller.callServerEndpoint<List<int>>(
        'nfo',
        'listSeasonNumbersWithPoster',
        {'tvShowId': tvShowId},
      );

  /// Replace the display image by downloading [imageUrl].
  /// For season posters, pass [season] with [mediaKind] = tvShow.
  _i2.Future<bool> setMediaImageFromUrl(
    _i23.MediaKind mediaKind,
    int mediaId,
    String imageUrl,
    int? season,
  ) =>
      caller.callServerEndpoint<bool>(
        'nfo',
        'setMediaImageFromUrl',
        {
          'mediaKind': mediaKind,
          'mediaId': mediaId,
          'imageUrl': imageUrl,
          'season': season,
        },
      );

  /// Upload a replacement display image.
  /// For season posters, pass [season] with [mediaKind] = tvShow.
  _i2.Future<bool> uploadMediaImage(
    _i23.MediaKind mediaKind,
    int mediaId,
    _i16.ByteData imageBytes,
    String? fileName,
    String? contentType,
    int? season,
  ) =>
      caller.callServerEndpoint<bool>(
        'nfo',
        'uploadMediaImage',
        {
          'mediaKind': mediaKind,
          'mediaId': mediaId,
          'imageBytes': imageBytes,
          'fileName': fileName,
          'contentType': contentType,
          'season': season,
        },
      );

  _i2.Future<_i24.MovieDetail> getMovieDetail(int movieId) =>
      caller.callServerEndpoint<_i24.MovieDetail>(
        'nfo',
        'getMovieDetail',
        {'movieId': movieId},
      );

  _i2.Future<_i14.Movie> updateMovie(_i14.Movie movie) =>
      caller.callServerEndpoint<_i14.Movie>(
        'nfo',
        'updateMovie',
        {'movie': movie},
      );

  _i2.Future<bool> replaceRatings(
    _i23.MediaKind mediaKind,
    int mediaId,
    List<_i25.Rating> ratings,
  ) =>
      caller.callServerEndpoint<bool>(
        'nfo',
        'replaceRatings',
        {
          'mediaKind': mediaKind,
          'mediaId': mediaId,
          'ratings': ratings,
        },
      );

  _i2.Future<bool> replaceExternalIds(
    _i23.MediaKind mediaKind,
    int mediaId,
    List<_i26.ExternalId> externalIds,
  ) =>
      caller.callServerEndpoint<bool>(
        'nfo',
        'replaceExternalIds',
        {
          'mediaKind': mediaKind,
          'mediaId': mediaId,
          'externalIds': externalIds,
        },
      );

  _i2.Future<bool> replaceNamedSeasons(
    int tvShowId,
    List<_i27.NamedSeason> seasons,
  ) =>
      caller.callServerEndpoint<bool>(
        'nfo',
        'replaceNamedSeasons',
        {
          'tvShowId': tvShowId,
          'seasons': seasons,
        },
      );

  _i2.Future<bool> replaceCredits(
    _i23.MediaKind mediaKind,
    int mediaId,
    List<_i28.CreditDraft> drafts,
  ) =>
      caller.callServerEndpoint<bool>(
        'nfo',
        'replaceCredits',
        {
          'mediaKind': mediaKind,
          'mediaId': mediaId,
          'drafts': drafts,
        },
      );

  _i2.Future<bool> replaceArtwork(
    _i23.MediaKind mediaKind,
    int mediaId,
    List<_i29.Artwork> artwork,
  ) =>
      caller.callServerEndpoint<bool>(
        'nfo',
        'replaceArtwork',
        {
          'mediaKind': mediaKind,
          'mediaId': mediaId,
          'artwork': artwork,
        },
      );

  _i2.Future<String> exportNfo(
    _i23.MediaKind mediaKind,
    int mediaId,
  ) =>
      caller.callServerEndpoint<String>(
        'nfo',
        'exportNfo',
        {
          'mediaKind': mediaKind,
          'mediaId': mediaId,
        },
      );

  _i2.Future<String> restoreNfo(
    _i23.MediaKind mediaKind,
    int mediaId,
    bool preferOriginal,
  ) =>
      caller.callServerEndpoint<String>(
        'nfo',
        'restoreNfo',
        {
          'mediaKind': mediaKind,
          'mediaId': mediaId,
          'preferOriginal': preferOriginal,
        },
      );

  _i2.Future<String> previewNfoXml(
    _i23.MediaKind mediaKind,
    int mediaId,
  ) =>
      caller.callServerEndpoint<String>(
        'nfo',
        'previewNfoXml',
        {
          'mediaKind': mediaKind,
          'mediaId': mediaId,
        },
      );

  _i2.Future<List<_i30.Person>> searchPeople(String query) =>
      caller.callServerEndpoint<List<_i30.Person>>(
        'nfo',
        'searchPeople',
        {'query': query},
      );
}

/// {@category Endpoint}
class EndpointPerson extends _i1.EndpointRef {
  EndpointPerson(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'person';

  _i2.Future<List<_i30.Person>> search(String query) =>
      caller.callServerEndpoint<List<_i30.Person>>(
        'person',
        'search',
        {'query': query},
      );

  /// Create a person by name (for adding cast/crew).
  _i2.Future<_i30.Person> create(String name) =>
      caller.callServerEndpoint<_i30.Person>(
        'person',
        'create',
        {'name': name},
      );

  /// Update a person's display name.
  _i2.Future<_i31.PersonDetail> updateName(
    int personId,
    String name,
  ) =>
      caller.callServerEndpoint<_i31.PersonDetail>(
        'person',
        'updateName',
        {
          'personId': personId,
          'name': name,
        },
      );

  _i2.Future<_i31.PersonDetail> getDetail(int personId) =>
      caller.callServerEndpoint<_i31.PersonDetail>(
        'person',
        'getDetail',
        {'personId': personId},
      );

  _i2.Future<_i16.ByteData?> getImage(int personId) =>
      caller.callServerEndpoint<_i16.ByteData?>(
        'person',
        'getImage',
        {'personId': personId},
      );

  /// Set/replace the person's image by downloading [imageUrl].
  _i2.Future<_i31.PersonDetail> setImageFromUrl(
    int personId,
    String imageUrl,
  ) =>
      caller.callServerEndpoint<_i31.PersonDetail>(
        'person',
        'setImageFromUrl',
        {
          'personId': personId,
          'imageUrl': imageUrl,
        },
      );

  /// Upload image bytes for a person (from the Flutter client file picker).
  _i2.Future<_i31.PersonDetail> uploadImage(
    int personId,
    _i16.ByteData imageBytes,
    String? fileName,
    String? contentType,
  ) =>
      caller.callServerEndpoint<_i31.PersonDetail>(
        'person',
        'uploadImage',
        {
          'personId': personId,
          'imageBytes': imageBytes,
          'fileName': fileName,
          'contentType': contentType,
        },
      );

  /// Re-download image from the stored remote thumb URL if present.
  _i2.Future<_i30.Person> refreshImage(int personId) =>
      caller.callServerEndpoint<_i30.Person>(
        'person',
        'refreshImage',
        {'personId': personId},
      );
}

/// {@category Endpoint}
class EndpointSubtitle extends _i1.EndpointRef {
  EndpointSubtitle(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'subtitle';

  _i2.Future<_i32.SubtitleTrackDetail> importSrt(
    String srtPath,
    int? episodeId,
    int? movieId,
    String? language,
  ) =>
      caller.callServerEndpoint<_i32.SubtitleTrackDetail>(
        'subtitle',
        'importSrt',
        {
          'srtPath': srtPath,
          'episodeId': episodeId,
          'movieId': movieId,
          'language': language,
        },
      );

  /// Import a single SRT from uploaded content (no server disk required).
  _i2.Future<_i32.SubtitleTrackDetail> importSrtContent(
    String content,
    String fileName,
  ) =>
      caller.callServerEndpoint<_i32.SubtitleTrackDetail>(
        'subtitle',
        'importSrtContent',
        {
          'content': content,
          'fileName': fileName,
        },
      );

  /// Bulk import SRT uploads. Match by basename to an already-imported NFO
  /// (`Movie.nfo` + `Movie.srt` or `Movie.en.srt`).
  _i2.Future<_i8.ImportBatchResult> importSrtBatch(
          List<_i33.SrtUpload> uploads) =>
      caller.callServerEndpoint<_i8.ImportBatchResult>(
        'subtitle',
        'importSrtBatch',
        {'uploads': uploads},
      );

  _i2.Future<_i32.SubtitleTrackDetail> getTrack(int trackId) =>
      caller.callServerEndpoint<_i32.SubtitleTrackDetail>(
        'subtitle',
        'getTrack',
        {'trackId': trackId},
      );

  /// Create an empty subtitle track for authoring (movie or episode).
  _i2.Future<_i32.SubtitleTrackDetail> createTrack(
    int? movieId,
    int? episodeId,
    String? language,
  ) =>
      caller.callServerEndpoint<_i32.SubtitleTrackDetail>(
        'subtitle',
        'createTrack',
        {
          'movieId': movieId,
          'episodeId': episodeId,
          'language': language,
        },
      );

  _i2.Future<_i32.SubtitleTrackDetail> saveCues(
    int trackId,
    List<_i34.SubtitleCue> cues,
  ) =>
      caller.callServerEndpoint<_i32.SubtitleTrackDetail>(
        'subtitle',
        'saveCues',
        {
          'trackId': trackId,
          'cues': cues,
        },
      );

  _i2.Future<String> exportSrt(int trackId) =>
      caller.callServerEndpoint<String>(
        'subtitle',
        'exportSrt',
        {'trackId': trackId},
      );

  /// Return current SRT content for browser download (does not write to disk).
  _i2.Future<String> previewSrt(int trackId) =>
      caller.callServerEndpoint<String>(
        'subtitle',
        'previewSrt',
        {'trackId': trackId},
      );

  /// Download subtitles from a direct .srt or .zip URL and replace this track's cues.
  _i2.Future<_i32.SubtitleTrackDetail> importFromUrl(
    int trackId,
    String url,
  ) =>
      caller.callServerEndpoint<_i32.SubtitleTrackDetail>(
        'subtitle',
        'importFromUrl',
        {
          'trackId': trackId,
          'url': url,
        },
      );
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    _i1.AuthenticationKeyManager? authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )? onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
          host,
          _i35.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    admin = EndpointAdmin(this);
    example = EndpointExample(this);
    library = EndpointLibrary(this);
    nfo = EndpointNfo(this);
    person = EndpointPerson(this);
    subtitle = EndpointSubtitle(this);
  }

  late final EndpointAdmin admin;

  late final EndpointExample example;

  late final EndpointLibrary library;

  late final EndpointNfo nfo;

  late final EndpointPerson person;

  late final EndpointSubtitle subtitle;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
        'admin': admin,
        'example': example,
        'library': library,
        'nfo': nfo,
        'person': person,
        'subtitle': subtitle,
      };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}
