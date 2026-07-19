import 'package:kodi_file_manager_server/src/generated/protocol.dart';

/// Plain JSON maps for the public REST API (no Serverpod class wrappers).
class RestJson {
  static String? _date(DateTime? value) => value?.toUtc().toIso8601String();

  static Map<String, dynamic> movieSummary(Movie m) => {
        'id': m.id,
        'title': m.title,
        'year': m.year,
        'studio': m.studio,
        'genres': m.genres,
        'premiered': _date(m.premiered),
        'runtime': m.runtime,
        'mpaa': m.mpaa,
      };

  static Map<String, dynamic> tvShowSummary(TvShow s) => {
        'id': s.id,
        'title': s.title,
        'year': s.year,
        'studio': s.studio,
        'genres': s.genres,
        'status': s.status,
        'premiered': _date(s.premiered),
        'seasonCount': s.seasonCount,
        'episodeCount': s.episodeCount,
      };

  static Map<String, dynamic> episodeSummary(Episode e) => {
        'id': e.id,
        'tvShowId': e.tvShowId,
        'title': e.title,
        'season': e.season,
        'episode': e.episodeNumber,
        'aired': _date(e.aired),
        'runtime': e.runtime,
      };

  static Map<String, dynamic> musicVideoSummary(MusicVideo v) => {
        'id': v.id,
        'title': v.title,
        'artists': v.artists,
        'year': v.year,
        'genres': v.genres,
        'premiered': _date(v.premiered),
      };

  static Map<String, dynamic> albumSummary(Album a) => {
        'id': a.id,
        'title': a.title,
        'year': a.year,
        'label': a.label,
        'albumType': a.albumType,
        'genres': a.genres,
      };

  static Map<String, dynamic> artistSummary(Artist a) => {
        'id': a.id,
        'name': a.name,
        'sortName': a.sortName,
        'artistType': a.artistType,
        'genres': a.genres,
      };

  static Map<String, dynamic> personSummary(Person p) => {
        'id': p.id,
        'name': p.name,
        'hasLocalImage': p.localImagePath != null,
      };

  static Map<String, dynamic> externalId(ExternalId id) => {
        'type': id.type,
        'value': id.value,
        'default': id.isDefault,
      };

  static Map<String, dynamic> rating(Rating r) => {
        'name': r.name,
        'value': r.value,
        'votes': r.votes,
        'max': r.max,
        'default': r.isDefault,
      };

  static Map<String, dynamic> artwork(Artwork a) => {
        'id': a.id,
        'aspect': a.aspect,
        'type': a.type,
        'season': a.season,
        'url': a.url,
        'hasLocalImage': a.localImagePath != null,
        'sortOrder': a.sortOrder,
      };

  static Map<String, dynamic> credit(CreditWithPerson c) => {
        'personId': c.person.id,
        'name': c.person.name,
        'role': c.credit.role.name,
        'character': c.credit.character,
        'sortOrder': c.credit.sortOrder,
        'hasLocalImage': c.person.localImagePath != null,
      };

  static Map<String, dynamic> namedSeason(NamedSeason s) => {
        'number': s.number,
        'name': s.name,
      };

  static Map<String, dynamic> movieDetail(MovieDetail d) => {
        'movie': {
          ...movieSummary(d.movie),
          'sortTitle': d.movie.sortTitle,
          'originalTitle': d.movie.originalTitle,
          'plot': d.movie.plot,
          'outline': d.movie.outline,
          'tagline': d.movie.tagline,
          'certification': d.movie.certification,
          'countries': d.movie.countries,
          'tags': d.movie.tags,
          'setName': d.movie.setName,
          'setOverview': d.movie.setOverview,
          'setTmdbId': d.movie.setTmdbId,
          'status': d.movie.status,
          'userrating': d.movie.userrating,
          'trailer': d.movie.trailer,
          'nfoPath': d.movie.nfoPath,
          'directoryPath': d.movie.directoryPath,
          'videoPath': d.movie.videoPath,
        },
        'ratings': d.ratings.map(rating).toList(),
        'externalIds': d.externalIds.map(externalId).toList(),
        'artwork': d.artwork.map(artwork).toList(),
        'credits': d.credits.map(credit).toList(),
      };

  static Map<String, dynamic> tvShowDetail(TvShowDetail d) => {
        'tvShow': {
          ...tvShowSummary(d.tvShow),
          'sortTitle': d.tvShow.sortTitle,
          'originalTitle': d.tvShow.originalTitle,
          'showTitle': d.tvShow.showTitle,
          'plot': d.tvShow.plot,
          'outline': d.tvShow.outline,
          'tagline': d.tvShow.tagline,
          'mpaa': d.tvShow.mpaa,
          'certification': d.tvShow.certification,
          'tags': d.tvShow.tags,
          'runtime': d.tvShow.runtime,
          'userrating': d.tvShow.userrating,
          'trailer': d.tvShow.trailer,
          'nfoPath': d.tvShow.nfoPath,
          'directoryPath': d.tvShow.directoryPath,
        },
        'ratings': d.ratings.map(rating).toList(),
        'externalIds': d.externalIds.map(externalId).toList(),
        'artwork': d.artwork.map(artwork).toList(),
        'credits': d.credits.map(credit).toList(),
        'namedSeasons': d.namedSeasons.map(namedSeason).toList(),
      };

  static Map<String, dynamic> episodeDetail(EpisodeDetail d) => {
        'episode': {
          ...episodeSummary(d.episode),
          'showTitle': d.episode.showTitle,
          'plot': d.episode.plot,
          'outline': d.episode.outline,
          'mpaa': d.episode.mpaa,
          'studio': d.episode.studio,
          'genres': d.episode.genres,
          'thumb': d.episode.thumb,
          'nfoPath': d.episode.nfoPath,
          'videoPath': d.episode.videoPath,
        },
        'ratings': d.ratings.map(rating).toList(),
        'externalIds': d.externalIds.map(externalId).toList(),
        'artwork': d.artwork.map(artwork).toList(),
        'credits': d.credits.map(credit).toList(),
      };

  static Map<String, dynamic> musicVideoDetail(MusicVideoDetail d) => {
        'musicVideo': {
          ...musicVideoSummary(d.musicVideo),
          'plot': d.musicVideo.plot,
          'album': d.musicVideo.album,
          'track': d.musicVideo.track,
          'nfoPath': d.musicVideo.nfoPath,
          'directoryPath': d.musicVideo.directoryPath,
          'videoPath': d.musicVideo.videoPath,
        },
        'ratings': d.ratings.map(rating).toList(),
        'externalIds': d.externalIds.map(externalId).toList(),
        'artwork': d.artwork.map(artwork).toList(),
        'credits': d.credits.map(credit).toList(),
      };

  static Map<String, dynamic> albumDetail(AlbumDetail d) => {
        'album': {
          ...albumSummary(d.album),
          'styles': d.album.styles,
          'moods': d.album.moods,
          'themes': d.album.themes,
          'compilation': d.album.compilation,
          'boxset': d.album.boxset,
          'review': d.album.review,
          'releaseDate': _date(d.album.releaseDate),
          'rating': d.album.rating,
          'userrating': d.album.userrating,
          'votes': d.album.votes,
          'musicBrainzAlbumId': d.album.musicBrainzAlbumId,
          'nfoPath': d.album.nfoPath,
          'directoryPath': d.album.directoryPath,
        },
        'artistCredits': [
          for (final c in d.artistCredits)
            {
              'artistName': c.artistName,
              'musicBrainzArtistId': c.musicBrainzArtistId,
              'sortOrder': c.sortOrder,
            },
        ],
        'externalIds': d.externalIds.map(externalId).toList(),
        'artwork': d.artwork.map(artwork).toList(),
      };

  static Map<String, dynamic> artistDetail(ArtistDetail d) => {
        'artist': {
          ...artistSummary(d.artist),
          'gender': d.artist.gender,
          'disambiguation': d.artist.disambiguation,
          'styles': d.artist.styles,
          'moods': d.artist.moods,
          'yearsActive': d.artist.yearsActive,
          'born': d.artist.born,
          'formed': d.artist.formed,
          'biography': d.artist.biography,
          'died': d.artist.died,
          'disbanded': d.artist.disbanded,
          'musicBrainzArtistId': d.artist.musicBrainzArtistId,
          'nfoPath': d.artist.nfoPath,
          'directoryPath': d.artist.directoryPath,
        },
        'externalIds': d.externalIds.map(externalId).toList(),
        'artwork': d.artwork.map(artwork).toList(),
      };
}
