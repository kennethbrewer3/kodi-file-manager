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
import 'package:kodi_file_manager_client/src/protocol/library_root.dart' as _i3;
import 'package:kodi_file_manager_client/src/protocol/file_entry.dart' as _i4;
import 'package:kodi_file_manager_client/src/protocol/import_result.dart'
    as _i5;
import 'package:kodi_file_manager_client/src/protocol/tv_show.dart' as _i6;
import 'package:kodi_file_manager_client/src/protocol/episode.dart' as _i7;
import 'package:kodi_file_manager_client/src/protocol/tv_show_detail.dart'
    as _i8;
import 'package:kodi_file_manager_client/src/protocol/episode_detail.dart'
    as _i9;
import 'package:kodi_file_manager_client/src/protocol/movie.dart' as _i10;
import 'package:kodi_file_manager_client/src/protocol/movie_detail.dart'
    as _i11;
import 'package:kodi_file_manager_client/src/protocol/media_kind.dart' as _i12;
import 'package:kodi_file_manager_client/src/protocol/person.dart' as _i13;
import 'package:kodi_file_manager_client/src/protocol/subtitle_track_detail.dart'
    as _i14;
import 'package:kodi_file_manager_client/src/protocol/subtitle_cue.dart'
    as _i15;
import 'protocol.dart' as _i16;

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

  _i2.Future<List<_i3.LibraryRoot>> listRoots() =>
      caller.callServerEndpoint<List<_i3.LibraryRoot>>(
        'library',
        'listRoots',
        {},
      );

  _i2.Future<_i3.LibraryRoot> addRoot(
    String name,
    String path,
    String? label,
  ) =>
      caller.callServerEndpoint<_i3.LibraryRoot>(
        'library',
        'addRoot',
        {
          'name': name,
          'path': path,
          'label': label,
        },
      );

  _i2.Future<List<_i4.FileEntry>> listDirectory(String directoryPath) =>
      caller.callServerEndpoint<List<_i4.FileEntry>>(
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

  _i2.Future<_i5.ImportResult> importNfo(String nfoPath) =>
      caller.callServerEndpoint<_i5.ImportResult>(
        'nfo',
        'importNfo',
        {'nfoPath': nfoPath},
      );

  _i2.Future<List<_i6.TvShow>> listTvShows() =>
      caller.callServerEndpoint<List<_i6.TvShow>>(
        'nfo',
        'listTvShows',
        {},
      );

  _i2.Future<List<_i7.Episode>> listEpisodes(int tvShowId) =>
      caller.callServerEndpoint<List<_i7.Episode>>(
        'nfo',
        'listEpisodes',
        {'tvShowId': tvShowId},
      );

  _i2.Future<_i8.TvShowDetail> getTvShowDetail(int tvShowId) =>
      caller.callServerEndpoint<_i8.TvShowDetail>(
        'nfo',
        'getTvShowDetail',
        {'tvShowId': tvShowId},
      );

  _i2.Future<_i9.EpisodeDetail> getEpisodeDetail(int episodeId) =>
      caller.callServerEndpoint<_i9.EpisodeDetail>(
        'nfo',
        'getEpisodeDetail',
        {'episodeId': episodeId},
      );

  _i2.Future<_i6.TvShow> updateTvShow(_i6.TvShow tvShow) =>
      caller.callServerEndpoint<_i6.TvShow>(
        'nfo',
        'updateTvShow',
        {'tvShow': tvShow},
      );

  _i2.Future<_i7.Episode> updateEpisode(_i7.Episode episode) =>
      caller.callServerEndpoint<_i7.Episode>(
        'nfo',
        'updateEpisode',
        {'episode': episode},
      );

  _i2.Future<List<_i10.Movie>> listMovies() =>
      caller.callServerEndpoint<List<_i10.Movie>>(
        'nfo',
        'listMovies',
        {},
      );

  _i2.Future<_i11.MovieDetail> getMovieDetail(int movieId) =>
      caller.callServerEndpoint<_i11.MovieDetail>(
        'nfo',
        'getMovieDetail',
        {'movieId': movieId},
      );

  _i2.Future<_i10.Movie> updateMovie(_i10.Movie movie) =>
      caller.callServerEndpoint<_i10.Movie>(
        'nfo',
        'updateMovie',
        {'movie': movie},
      );

  _i2.Future<String> exportNfo(
    _i12.MediaKind mediaKind,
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
    _i12.MediaKind mediaKind,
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
    _i12.MediaKind mediaKind,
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

  _i2.Future<List<_i13.Person>> searchPeople(String query) =>
      caller.callServerEndpoint<List<_i13.Person>>(
        'nfo',
        'searchPeople',
        {'query': query},
      );
}

/// {@category Endpoint}
class EndpointSubtitle extends _i1.EndpointRef {
  EndpointSubtitle(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'subtitle';

  _i2.Future<_i14.SubtitleTrackDetail> importSrt(
    String srtPath,
    int? episodeId,
    int? movieId,
    String? language,
  ) =>
      caller.callServerEndpoint<_i14.SubtitleTrackDetail>(
        'subtitle',
        'importSrt',
        {
          'srtPath': srtPath,
          'episodeId': episodeId,
          'movieId': movieId,
          'language': language,
        },
      );

  _i2.Future<_i14.SubtitleTrackDetail> getTrack(int trackId) =>
      caller.callServerEndpoint<_i14.SubtitleTrackDetail>(
        'subtitle',
        'getTrack',
        {'trackId': trackId},
      );

  _i2.Future<_i14.SubtitleTrackDetail> saveCues(
    int trackId,
    List<_i15.SubtitleCue> cues,
  ) =>
      caller.callServerEndpoint<_i14.SubtitleTrackDetail>(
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
          _i16.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    example = EndpointExample(this);
    library = EndpointLibrary(this);
    nfo = EndpointNfo(this);
    subtitle = EndpointSubtitle(this);
  }

  late final EndpointExample example;

  late final EndpointLibrary library;

  late final EndpointNfo nfo;

  late final EndpointSubtitle subtitle;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
        'example': example,
        'library': library,
        'nfo': nfo,
        'subtitle': subtitle,
      };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}
