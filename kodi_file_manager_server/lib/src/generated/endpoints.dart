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
import '../endpoints/admin_endpoint.dart' as _i2;
import '../endpoints/example_endpoint.dart' as _i3;
import '../endpoints/library_endpoint.dart' as _i4;
import '../endpoints/nfo_endpoint.dart' as _i5;
import '../endpoints/person_endpoint.dart' as _i6;
import '../endpoints/subtitle_endpoint.dart' as _i7;
import 'package:kodi_file_manager_server/src/generated/nfo_upload.dart' as _i8;
import 'package:kodi_file_manager_server/src/generated/tv_show.dart' as _i9;
import 'package:kodi_file_manager_server/src/generated/episode.dart' as _i10;
import 'package:kodi_file_manager_server/src/generated/music_video.dart'
    as _i11;
import 'package:kodi_file_manager_server/src/generated/album.dart' as _i12;
import 'package:kodi_file_manager_server/src/generated/album_artist_credit_draft.dart'
    as _i13;
import 'package:kodi_file_manager_server/src/generated/artist.dart' as _i14;
import 'package:kodi_file_manager_server/src/generated/media_kind.dart' as _i15;
import 'dart:typed_data' as _i16;
import 'package:kodi_file_manager_server/src/generated/movie.dart' as _i17;
import 'package:kodi_file_manager_server/src/generated/rating.dart' as _i18;
import 'package:kodi_file_manager_server/src/generated/external_id.dart'
    as _i19;
import 'package:kodi_file_manager_server/src/generated/named_season.dart'
    as _i20;
import 'package:kodi_file_manager_server/src/generated/credit_draft.dart'
    as _i21;
import 'package:kodi_file_manager_server/src/generated/artwork.dart' as _i22;
import 'package:kodi_file_manager_server/src/generated/srt_upload.dart' as _i23;
import 'package:kodi_file_manager_server/src/generated/subtitle_cue.dart'
    as _i24;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'admin': _i2.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'example': _i3.ExampleEndpoint()
        ..initialize(
          server,
          'example',
          null,
        ),
      'library': _i4.LibraryEndpoint()
        ..initialize(
          server,
          'library',
          null,
        ),
      'nfo': _i5.NfoEndpoint()
        ..initialize(
          server,
          'nfo',
          null,
        ),
      'person': _i6.PersonEndpoint()
        ..initialize(
          server,
          'person',
          null,
        ),
      'subtitle': _i7.SubtitleEndpoint()
        ..initialize(
          server,
          'subtitle',
          null,
        ),
    };
    connectors['admin'] = _i1.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'clearAllData': _i1.MethodConnector(
          name: 'clearAllData',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['admin'] as _i2.AdminEndpoint).clearAllData(session),
        )
      },
    );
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
              (endpoints['example'] as _i3.ExampleEndpoint).hello(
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
              (endpoints['library'] as _i4.LibraryEndpoint).listRoots(session),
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
              (endpoints['library'] as _i4.LibraryEndpoint).addRoot(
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
              (endpoints['library'] as _i4.LibraryEndpoint).listDirectory(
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
              (endpoints['library'] as _i4.LibraryEndpoint).readTextFile(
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
              (endpoints['library'] as _i4.LibraryEndpoint).writeTextFile(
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
        'importFromTvdbUrl': _i1.MethodConnector(
          name: 'importFromTvdbUrl',
          params: {
            'url': _i1.ParameterDescription(
              name: 'url',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).importFromTvdbUrl(
            session,
            params['url'],
          ),
        ),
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
              (endpoints['nfo'] as _i5.NfoEndpoint).importNfo(
            session,
            params['nfoPath'],
          ),
        ),
        'importNfoContent': _i1.MethodConnector(
          name: 'importNfoContent',
          params: {
            'content': _i1.ParameterDescription(
              name: 'content',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'fileName': _i1.ParameterDescription(
              name: 'fileName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).importNfoContent(
            session,
            params['content'],
            params['fileName'],
          ),
        ),
        'importNfoBatch': _i1.MethodConnector(
          name: 'importNfoBatch',
          params: {
            'uploads': _i1.ParameterDescription(
              name: 'uploads',
              type: _i1.getType<List<_i8.NfoUpload>>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).importNfoBatch(
            session,
            params['uploads'],
          ),
        ),
        'listTvShows': _i1.MethodConnector(
          name: 'listTvShows',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).listTvShows(session),
        ),
        'createBlankTvShow': _i1.MethodConnector(
          name: 'createBlankTvShow',
          params: {
            'title': _i1.ParameterDescription(
              name: 'title',
              type: _i1.getType<String?>(),
              nullable: true,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).createBlankTvShow(
            session,
            params['title'],
          ),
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
              (endpoints['nfo'] as _i5.NfoEndpoint).listEpisodes(
            session,
            params['tvShowId'],
          ),
        ),
        'createBlankEpisode': _i1.MethodConnector(
          name: 'createBlankEpisode',
          params: {
            'tvShowId': _i1.ParameterDescription(
              name: 'tvShowId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'title': _i1.ParameterDescription(
              name: 'title',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'season': _i1.ParameterDescription(
              name: 'season',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'episodeNumber': _i1.ParameterDescription(
              name: 'episodeNumber',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).createBlankEpisode(
            session,
            params['tvShowId'],
            params['title'],
            params['season'],
            params['episodeNumber'],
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
              (endpoints['nfo'] as _i5.NfoEndpoint).getTvShowDetail(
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
              (endpoints['nfo'] as _i5.NfoEndpoint).getEpisodeDetail(
            session,
            params['episodeId'],
          ),
        ),
        'updateTvShow': _i1.MethodConnector(
          name: 'updateTvShow',
          params: {
            'tvShow': _i1.ParameterDescription(
              name: 'tvShow',
              type: _i1.getType<_i9.TvShow>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).updateTvShow(
            session,
            params['tvShow'],
          ),
        ),
        'updateEpisode': _i1.MethodConnector(
          name: 'updateEpisode',
          params: {
            'episode': _i1.ParameterDescription(
              name: 'episode',
              type: _i1.getType<_i10.Episode>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).updateEpisode(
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
              (endpoints['nfo'] as _i5.NfoEndpoint).listMovies(session),
        ),
        'createBlankMovie': _i1.MethodConnector(
          name: 'createBlankMovie',
          params: {
            'title': _i1.ParameterDescription(
              name: 'title',
              type: _i1.getType<String?>(),
              nullable: true,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).createBlankMovie(
            session,
            params['title'],
          ),
        ),
        'listMusicVideos': _i1.MethodConnector(
          name: 'listMusicVideos',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).listMusicVideos(session),
        ),
        'createBlankMusicVideo': _i1.MethodConnector(
          name: 'createBlankMusicVideo',
          params: {
            'title': _i1.ParameterDescription(
              name: 'title',
              type: _i1.getType<String?>(),
              nullable: true,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).createBlankMusicVideo(
            session,
            params['title'],
          ),
        ),
        'listMovieIdsWithPoster': _i1.MethodConnector(
          name: 'listMovieIdsWithPoster',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint)
                  .listMovieIdsWithPoster(session),
        ),
        'getMoviePosterImage': _i1.MethodConnector(
          name: 'getMoviePosterImage',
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
              (endpoints['nfo'] as _i5.NfoEndpoint).getMoviePosterImage(
            session,
            params['movieId'],
          ),
        ),
        'getArtworkImage': _i1.MethodConnector(
          name: 'getArtworkImage',
          params: {
            'artworkId': _i1.ParameterDescription(
              name: 'artworkId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).getArtworkImage(
            session,
            params['artworkId'],
          ),
        ),
        'listMusicVideoIdsWithPoster': _i1.MethodConnector(
          name: 'listMusicVideoIdsWithPoster',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint)
                  .listMusicVideoIdsWithPoster(session),
        ),
        'getMusicVideoPosterImage': _i1.MethodConnector(
          name: 'getMusicVideoPosterImage',
          params: {
            'musicVideoId': _i1.ParameterDescription(
              name: 'musicVideoId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).getMusicVideoPosterImage(
            session,
            params['musicVideoId'],
          ),
        ),
        'getMusicVideoDetail': _i1.MethodConnector(
          name: 'getMusicVideoDetail',
          params: {
            'musicVideoId': _i1.ParameterDescription(
              name: 'musicVideoId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).getMusicVideoDetail(
            session,
            params['musicVideoId'],
          ),
        ),
        'updateMusicVideo': _i1.MethodConnector(
          name: 'updateMusicVideo',
          params: {
            'musicVideo': _i1.ParameterDescription(
              name: 'musicVideo',
              type: _i1.getType<_i11.MusicVideo>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).updateMusicVideo(
            session,
            params['musicVideo'],
          ),
        ),
        'listAlbums': _i1.MethodConnector(
          name: 'listAlbums',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).listAlbums(session),
        ),
        'createBlankAlbum': _i1.MethodConnector(
          name: 'createBlankAlbum',
          params: {
            'title': _i1.ParameterDescription(
              name: 'title',
              type: _i1.getType<String?>(),
              nullable: true,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).createBlankAlbum(
            session,
            params['title'],
          ),
        ),
        'listAlbumIdsWithPoster': _i1.MethodConnector(
          name: 'listAlbumIdsWithPoster',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint)
                  .listAlbumIdsWithPoster(session),
        ),
        'getAlbumPosterImage': _i1.MethodConnector(
          name: 'getAlbumPosterImage',
          params: {
            'albumId': _i1.ParameterDescription(
              name: 'albumId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).getAlbumPosterImage(
            session,
            params['albumId'],
          ),
        ),
        'getAlbumDetail': _i1.MethodConnector(
          name: 'getAlbumDetail',
          params: {
            'albumId': _i1.ParameterDescription(
              name: 'albumId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).getAlbumDetail(
            session,
            params['albumId'],
          ),
        ),
        'updateAlbum': _i1.MethodConnector(
          name: 'updateAlbum',
          params: {
            'album': _i1.ParameterDescription(
              name: 'album',
              type: _i1.getType<_i12.Album>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).updateAlbum(
            session,
            params['album'],
          ),
        ),
        'replaceAlbumArtistCredits': _i1.MethodConnector(
          name: 'replaceAlbumArtistCredits',
          params: {
            'albumId': _i1.ParameterDescription(
              name: 'albumId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'drafts': _i1.ParameterDescription(
              name: 'drafts',
              type: _i1.getType<List<_i13.AlbumArtistCreditDraft>>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).replaceAlbumArtistCredits(
            session,
            params['albumId'],
            params['drafts'],
          ),
        ),
        'listArtists': _i1.MethodConnector(
          name: 'listArtists',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).listArtists(session),
        ),
        'createBlankArtist': _i1.MethodConnector(
          name: 'createBlankArtist',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String?>(),
              nullable: true,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).createBlankArtist(
            session,
            params['name'],
          ),
        ),
        'listArtistIdsWithPoster': _i1.MethodConnector(
          name: 'listArtistIdsWithPoster',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint)
                  .listArtistIdsWithPoster(session),
        ),
        'getArtistPosterImage': _i1.MethodConnector(
          name: 'getArtistPosterImage',
          params: {
            'artistId': _i1.ParameterDescription(
              name: 'artistId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).getArtistPosterImage(
            session,
            params['artistId'],
          ),
        ),
        'getArtistDetail': _i1.MethodConnector(
          name: 'getArtistDetail',
          params: {
            'artistId': _i1.ParameterDescription(
              name: 'artistId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).getArtistDetail(
            session,
            params['artistId'],
          ),
        ),
        'updateArtist': _i1.MethodConnector(
          name: 'updateArtist',
          params: {
            'artist': _i1.ParameterDescription(
              name: 'artist',
              type: _i1.getType<_i14.Artist>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).updateArtist(
            session,
            params['artist'],
          ),
        ),
        'listTvShowIdsWithPoster': _i1.MethodConnector(
          name: 'listTvShowIdsWithPoster',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint)
                  .listTvShowIdsWithPoster(session),
        ),
        'getTvShowPosterImage': _i1.MethodConnector(
          name: 'getTvShowPosterImage',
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
              (endpoints['nfo'] as _i5.NfoEndpoint).getTvShowPosterImage(
            session,
            params['tvShowId'],
          ),
        ),
        'listEpisodeIdsWithImage': _i1.MethodConnector(
          name: 'listEpisodeIdsWithImage',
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
              (endpoints['nfo'] as _i5.NfoEndpoint).listEpisodeIdsWithImage(
            session,
            params['tvShowId'],
          ),
        ),
        'getEpisodeImage': _i1.MethodConnector(
          name: 'getEpisodeImage',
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
              (endpoints['nfo'] as _i5.NfoEndpoint).getEpisodeImage(
            session,
            params['episodeId'],
          ),
        ),
        'getSeasonPosterImage': _i1.MethodConnector(
          name: 'getSeasonPosterImage',
          params: {
            'tvShowId': _i1.ParameterDescription(
              name: 'tvShowId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'season': _i1.ParameterDescription(
              name: 'season',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).getSeasonPosterImage(
            session,
            params['tvShowId'],
            params['season'],
          ),
        ),
        'listSeasonNumbersWithPoster': _i1.MethodConnector(
          name: 'listSeasonNumbersWithPoster',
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
              (endpoints['nfo'] as _i5.NfoEndpoint).listSeasonNumbersWithPoster(
            session,
            params['tvShowId'],
          ),
        ),
        'setMediaImageFromUrl': _i1.MethodConnector(
          name: 'setMediaImageFromUrl',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i15.MediaKind>(),
              nullable: false,
            ),
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'imageUrl': _i1.ParameterDescription(
              name: 'imageUrl',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'season': _i1.ParameterDescription(
              name: 'season',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).setMediaImageFromUrl(
            session,
            params['mediaKind'],
            params['mediaId'],
            params['imageUrl'],
            params['season'],
          ),
        ),
        'uploadMediaImage': _i1.MethodConnector(
          name: 'uploadMediaImage',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i15.MediaKind>(),
              nullable: false,
            ),
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'imageBytes': _i1.ParameterDescription(
              name: 'imageBytes',
              type: _i1.getType<_i16.ByteData>(),
              nullable: false,
            ),
            'fileName': _i1.ParameterDescription(
              name: 'fileName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'contentType': _i1.ParameterDescription(
              name: 'contentType',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'season': _i1.ParameterDescription(
              name: 'season',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).uploadMediaImage(
            session,
            params['mediaKind'],
            params['mediaId'],
            params['imageBytes'],
            params['fileName'],
            params['contentType'],
            params['season'],
          ),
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
              (endpoints['nfo'] as _i5.NfoEndpoint).getMovieDetail(
            session,
            params['movieId'],
          ),
        ),
        'updateMovie': _i1.MethodConnector(
          name: 'updateMovie',
          params: {
            'movie': _i1.ParameterDescription(
              name: 'movie',
              type: _i1.getType<_i17.Movie>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).updateMovie(
            session,
            params['movie'],
          ),
        ),
        'replaceRatings': _i1.MethodConnector(
          name: 'replaceRatings',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i15.MediaKind>(),
              nullable: false,
            ),
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'ratings': _i1.ParameterDescription(
              name: 'ratings',
              type: _i1.getType<List<_i18.Rating>>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).replaceRatings(
            session,
            params['mediaKind'],
            params['mediaId'],
            params['ratings'],
          ),
        ),
        'replaceExternalIds': _i1.MethodConnector(
          name: 'replaceExternalIds',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i15.MediaKind>(),
              nullable: false,
            ),
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'externalIds': _i1.ParameterDescription(
              name: 'externalIds',
              type: _i1.getType<List<_i19.ExternalId>>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).replaceExternalIds(
            session,
            params['mediaKind'],
            params['mediaId'],
            params['externalIds'],
          ),
        ),
        'replaceNamedSeasons': _i1.MethodConnector(
          name: 'replaceNamedSeasons',
          params: {
            'tvShowId': _i1.ParameterDescription(
              name: 'tvShowId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'seasons': _i1.ParameterDescription(
              name: 'seasons',
              type: _i1.getType<List<_i20.NamedSeason>>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).replaceNamedSeasons(
            session,
            params['tvShowId'],
            params['seasons'],
          ),
        ),
        'replaceCredits': _i1.MethodConnector(
          name: 'replaceCredits',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i15.MediaKind>(),
              nullable: false,
            ),
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'drafts': _i1.ParameterDescription(
              name: 'drafts',
              type: _i1.getType<List<_i21.CreditDraft>>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).replaceCredits(
            session,
            params['mediaKind'],
            params['mediaId'],
            params['drafts'],
          ),
        ),
        'replaceArtwork': _i1.MethodConnector(
          name: 'replaceArtwork',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i15.MediaKind>(),
              nullable: false,
            ),
            'mediaId': _i1.ParameterDescription(
              name: 'mediaId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'artwork': _i1.ParameterDescription(
              name: 'artwork',
              type: _i1.getType<List<_i22.Artwork>>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nfo'] as _i5.NfoEndpoint).replaceArtwork(
            session,
            params['mediaKind'],
            params['mediaId'],
            params['artwork'],
          ),
        ),
        'exportNfo': _i1.MethodConnector(
          name: 'exportNfo',
          params: {
            'mediaKind': _i1.ParameterDescription(
              name: 'mediaKind',
              type: _i1.getType<_i15.MediaKind>(),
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
              (endpoints['nfo'] as _i5.NfoEndpoint).exportNfo(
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
              type: _i1.getType<_i15.MediaKind>(),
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
              (endpoints['nfo'] as _i5.NfoEndpoint).restoreNfo(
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
              type: _i1.getType<_i15.MediaKind>(),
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
              (endpoints['nfo'] as _i5.NfoEndpoint).previewNfoXml(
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
              (endpoints['nfo'] as _i5.NfoEndpoint).searchPeople(
            session,
            params['query'],
          ),
        ),
      },
    );
    connectors['person'] = _i1.EndpointConnector(
      name: 'person',
      endpoint: endpoints['person']!,
      methodConnectors: {
        'search': _i1.MethodConnector(
          name: 'search',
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
              (endpoints['person'] as _i6.PersonEndpoint).search(
            session,
            params['query'],
          ),
        ),
        'create': _i1.MethodConnector(
          name: 'create',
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
              (endpoints['person'] as _i6.PersonEndpoint).create(
            session,
            params['name'],
          ),
        ),
        'updateName': _i1.MethodConnector(
          name: 'updateName',
          params: {
            'personId': _i1.ParameterDescription(
              name: 'personId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['person'] as _i6.PersonEndpoint).updateName(
            session,
            params['personId'],
            params['name'],
          ),
        ),
        'getDetail': _i1.MethodConnector(
          name: 'getDetail',
          params: {
            'personId': _i1.ParameterDescription(
              name: 'personId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['person'] as _i6.PersonEndpoint).getDetail(
            session,
            params['personId'],
          ),
        ),
        'getImage': _i1.MethodConnector(
          name: 'getImage',
          params: {
            'personId': _i1.ParameterDescription(
              name: 'personId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['person'] as _i6.PersonEndpoint).getImage(
            session,
            params['personId'],
          ),
        ),
        'setImageFromUrl': _i1.MethodConnector(
          name: 'setImageFromUrl',
          params: {
            'personId': _i1.ParameterDescription(
              name: 'personId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'imageUrl': _i1.ParameterDescription(
              name: 'imageUrl',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['person'] as _i6.PersonEndpoint).setImageFromUrl(
            session,
            params['personId'],
            params['imageUrl'],
          ),
        ),
        'uploadImage': _i1.MethodConnector(
          name: 'uploadImage',
          params: {
            'personId': _i1.ParameterDescription(
              name: 'personId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'imageBytes': _i1.ParameterDescription(
              name: 'imageBytes',
              type: _i1.getType<_i16.ByteData>(),
              nullable: false,
            ),
            'fileName': _i1.ParameterDescription(
              name: 'fileName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'contentType': _i1.ParameterDescription(
              name: 'contentType',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['person'] as _i6.PersonEndpoint).uploadImage(
            session,
            params['personId'],
            params['imageBytes'],
            params['fileName'],
            params['contentType'],
          ),
        ),
        'refreshImage': _i1.MethodConnector(
          name: 'refreshImage',
          params: {
            'personId': _i1.ParameterDescription(
              name: 'personId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['person'] as _i6.PersonEndpoint).refreshImage(
            session,
            params['personId'],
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
              (endpoints['subtitle'] as _i7.SubtitleEndpoint).importSrt(
            session,
            params['srtPath'],
            params['episodeId'],
            params['movieId'],
            params['language'],
          ),
        ),
        'importSrtContent': _i1.MethodConnector(
          name: 'importSrtContent',
          params: {
            'content': _i1.ParameterDescription(
              name: 'content',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'fileName': _i1.ParameterDescription(
              name: 'fileName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['subtitle'] as _i7.SubtitleEndpoint).importSrtContent(
            session,
            params['content'],
            params['fileName'],
          ),
        ),
        'importSrtBatch': _i1.MethodConnector(
          name: 'importSrtBatch',
          params: {
            'uploads': _i1.ParameterDescription(
              name: 'uploads',
              type: _i1.getType<List<_i23.SrtUpload>>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['subtitle'] as _i7.SubtitleEndpoint).importSrtBatch(
            session,
            params['uploads'],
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
              (endpoints['subtitle'] as _i7.SubtitleEndpoint).getTrack(
            session,
            params['trackId'],
          ),
        ),
        'createTrack': _i1.MethodConnector(
          name: 'createTrack',
          params: {
            'movieId': _i1.ParameterDescription(
              name: 'movieId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'episodeId': _i1.ParameterDescription(
              name: 'episodeId',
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
              (endpoints['subtitle'] as _i7.SubtitleEndpoint).createTrack(
            session,
            params['movieId'],
            params['episodeId'],
            params['language'],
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
              type: _i1.getType<List<_i24.SubtitleCue>>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['subtitle'] as _i7.SubtitleEndpoint).saveCues(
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
              (endpoints['subtitle'] as _i7.SubtitleEndpoint).exportSrt(
            session,
            params['trackId'],
          ),
        ),
        'previewSrt': _i1.MethodConnector(
          name: 'previewSrt',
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
              (endpoints['subtitle'] as _i7.SubtitleEndpoint).previewSrt(
            session,
            params['trackId'],
          ),
        ),
        'importFromUrl': _i1.MethodConnector(
          name: 'importFromUrl',
          params: {
            'trackId': _i1.ParameterDescription(
              name: 'trackId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'url': _i1.ParameterDescription(
              name: 'url',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['subtitle'] as _i7.SubtitleEndpoint).importFromUrl(
            session,
            params['trackId'],
            params['url'],
          ),
        ),
      },
    );
  }
}
