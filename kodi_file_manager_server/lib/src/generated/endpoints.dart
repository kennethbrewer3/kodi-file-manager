/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import '../endpoints/example_endpoint.dart' as _i2;
import '../endpoints/library_endpoint.dart' as _i3;
import '../endpoints/nfo_endpoint.dart' as _i4;
import '../endpoints/subtitle_endpoint.dart' as _i5;
import 'package:kodi_file_manager_server/src/generated/tv_show.dart' as _i6;
import 'package:kodi_file_manager_server/src/generated/episode.dart' as _i7;
import 'package:kodi_file_manager_server/src/generated/movie.dart' as _i8;
import 'package:kodi_file_manager_server/src/generated/media_kind.dart' as _i9;
import 'package:kodi_file_manager_server/src/generated/subtitle_cue.dart'
    as _i10;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'example': _i2.ExampleEndpoint()
        ..initialize(
          server,
          'example',
          null,
        ),
      'library': _i3.LibraryEndpoint()
        ..initialize(
          server,
          'library',
          null,
        ),
      'nfo': _i4.NfoEndpoint()
        ..initialize(
          server,
          'nfo',
          null,
        ),
      'subtitle': _i5.SubtitleEndpoint()
        ..initialize(
          server,
          'subtitle',
          null,
        ),
    };
    connectors['example'] = _i1.EndpointConnector(
      name: 'example',
      endpoint: endpoints['example']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).hello(
            session,
            params['name'],
          ),
        )
      },
    );
    connectors['library'] = _i1.EndpointConnector(
      name: 'library',
      endpoint: endpoints['library']!,
      methodConnectors: {
        'listRoots': _i1.MethodConnector(
          name: 'listRoots',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['library'] as _i3.LibraryEndpoint).listRoots(session),
        ),
        'addRoot': _i1.MethodConnector(
          name: 'addRoot',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'path': _i1.ParameterDescription(
              name: 'path',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'label': _i1.ParameterDescription(
              name: 'label',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['library'] as _i3.LibraryEndpoint).addRoot(
            session,
            params['name'],
            params['path'],
            params['label'],
          ),
        ),
        'listDirectory': _i1.MethodConnector(
          name: 'listDirectory',
          params: {
            'directoryPath': _i1.ParameterDescription(
              name: 'directoryPath',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['library'] as _i3.LibraryEndpoint).listDirectory(
            session,
            params['directoryPath'],
          ),
        ),
        'readTextFile': _i1.MethodConnector(
          name: 'readTextFile',
          params: {
            'filePath': _i1.ParameterDescription(
              name: 'filePath',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['library'] as _i3.LibraryEndpoint).readTextFile(
            session,
            params['filePath'],
          ),
        ),
        'writeTextFile': _i1.MethodConnector(
          name: 'writeTextFile',
          params: {
            'filePath': _i1.ParameterDescription(
              name: 'filePath',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'content': _i1.ParameterDescription(
              name: 'content',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['library'] as _i3.LibraryEndpoint).writeTextFile(
            session,
            params['filePath'],
            params['content'],
          ),
        ),
      },
    );
    connectors['nfo'] = _i1.EndpointConnector(
      name: 'nfo',
      endpoint: endpoints['nfo']!,
      methodConnectors: {
        'importNfo': _i1.MethodConnector(
          name: 'importNfo',
          params: {
            'nfoPath': _i1.ParameterDescription(
              name: 'nfoPath',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).importNfo(
            session,
            params['nfoPath'],
          ),
        ),
        'listTvShows': _i1.MethodConnector(
          name: 'listTvShows',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).listTvShows(session),
        ),
        'listEpisodes': _i1.MethodConnector(
          name: 'listEpisodes',
          params: {
            'tvShowId': _i1.ParameterDescription(
              name: 'tvShowId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).listEpisodes(
            session,
            params['tvShowId'],
          ),
        ),
        'getTvShowDetail': _i1.MethodConnector(
          name: 'getTvShowDetail',
          params: {
            'tvShowId': _i1.ParameterDescription(
              name: 'tvShowId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).getTvShowDetail(
            session,
            params['tvShowId'],
          ),
        ),
        'getEpisodeDetail': _i1.MethodConnector(
          name: 'getEpisodeDetail',
          params: {
            'episodeId': _i1.ParameterDescription(
              name: 'episodeId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).getEpisodeDetail(
            session,
            params['episodeId'],
          ),
        ),
        'updateTvShow': _i1.MethodConnector(
          name: 'updateTvShow',
          params: {
            'tvShow': _i1.ParameterDescription(
              name: 'tvShow',
              type: _i1.getType<_i6.TvShow>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).updateTvShow(
            session,
            params['tvShow'],
          ),
        ),
        'updateEpisode': _i1.MethodConnector(
          name: 'updateEpisode',
          params: {
            'episode': _i1.ParameterDescription(
              name: 'episode',
              type: _i1.getType<_i7.Episode>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).updateEpisode(
            session,
            params['episode'],
          ),
        ),
        'listMovies': _i1.MethodConnector(
          name: 'listMovies',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).listMovies(session),
        ),
        'getMovieDetail': _i1.MethodConnector(
          name: 'getMovieDetail',
          params: {
            'movieId': _i1.ParameterDescription(
              name: 'movieId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).getMovieDetail(
            session,
            params['movieId'],
          ),
        ),
        'updateMovie': _i1.MethodConnector(
          name: 'updateMovie',
          params: {
            'movie': _i1.ParameterDescription(
              name: 'movie',
              type: _i1.getType<_i8.Movie>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).updateMovie(
            session,
            params['movie'],
          ),
        ),
        'exportNfo': _i1.MethodConnector(
          name: 'exportNfo',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i9.MediaKind>(),
              nullable: false,
            ),
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).exportNfo(
            session,
            params['mediaKind'],
            params['mediaId'],
          ),
        ),
        'restoreNfo': _i1.MethodConnector(
          name: 'restoreNfo',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i9.MediaKind>(),
              nullable: false,
            ),
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'preferOriginal': _i1.ParameterDescription(
              name: 'preferOriginal',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).restoreNfo(
            session,
            params['mediaKind'],
            params['mediaId'],
            params['preferOriginal'],
          ),
        ),
        'previewNfoXml': _i1.MethodConnector(
          name: 'previewNfoXml',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i9.MediaKind>(),
              nullable: false,
            ),
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).previewNfoXml(
            session,
            params['mediaKind'],
            params['mediaId'],
          ),
        ),
        'searchPeople': _i1.MethodConnector(
          name: 'searchPeople',
          params: {
            'query': _i1.ParameterDescription(
              name: 'query',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i4.NfoEndpoint).searchPeople(
            session,
            params['query'],
          ),
        ),
      },
    );
    connectors['subtitle'] = _i1.EndpointConnector(
      name: 'subtitle',
      endpoint: endpoints['subtitle']!,
      methodConnectors: {
        'importSrt': _i1.MethodConnector(
          name: 'importSrt',
          params: {
            'srtPath': _i1.ParameterDescription(
              name: 'srtPath',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'episodeId': _i1.ParameterDescription(
              name: 'episodeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'movieId': _i1.ParameterDescription(
              name: 'movieId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'language': _i1.ParameterDescription(
              name: 'language',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['subtitle'] as _i5.SubtitleEndpoint).importSrt(
            session,
            params['srtPath'],
            params['episodeId'],
            params['movieId'],
            params['language'],
          ),
        ),
        'getTrack': _i1.MethodConnector(
          name: 'getTrack',
          params: {
            'trackId': _i1.ParameterDescription(
              name: 'trackId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['subtitle'] as _i5.SubtitleEndpoint).getTrack(
            session,
            params['trackId'],
          ),
        ),
        'saveCues': _i1.MethodConnector(
          name: 'saveCues',
          params: {
            'trackId': _i1.ParameterDescription(
              name: 'trackId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'cues': _i1.ParameterDescription(
              name: 'cues',
              type: _i1.getType<List<_i10.SubtitleCue>>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['subtitle'] as _i5.SubtitleEndpoint).saveCues(
            session,
            params['trackId'],
            params['cues'],
          ),
        ),
        'exportSrt': _i1.MethodConnector(
          name: 'exportSrt',
          params: {
            'trackId': _i1.ParameterDescription(
              name: 'trackId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['subtitle'] as _i5.SubtitleEndpoint).exportSrt(
            session,
            params['trackId'],
          ),
        ),
      },
    );
  }
}
