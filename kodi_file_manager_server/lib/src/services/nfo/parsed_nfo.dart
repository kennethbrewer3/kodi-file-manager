class ParsedRating {
  ParsedRating({
    required this.name,
    required this.value,
    this.votes,
    this.max,
    this.isDefault = false,
  });

  final String name;
  final double value;
  final int? votes;
  final double? max;
  final bool isDefault;
}

class ParsedExternalId {
  ParsedExternalId({
    required this.type,
    required this.value,
    this.isDefault = false,
  });

  final String type;
  final String value;
  final bool isDefault;
}

class ParsedArtwork {
  ParsedArtwork({
    required this.aspect,
    required this.url,
    this.type,
    this.season,
    this.preview,
    this.dim,
    this.colors,
    this.spoof,
    this.cache,
    this.sortOrder = 0,
  });

  final String aspect;
  final String url;
  final String? type;
  final int? season;
  final String? preview;
  final String? dim;
  final String? colors;
  final String? spoof;
  final String? cache;
  final int sortOrder;
}

class ParsedCredit {
  ParsedCredit({
    required this.name,
    required this.roleType,
    this.character,
    this.sortOrder = 0,
    this.thumb,
  });

  /// actor | director | writer | producer
  final String roleType;
  final String name;
  final String? character;
  final int sortOrder;
  final String? thumb;
}

class ParsedNamedSeason {
  ParsedNamedSeason({
    required this.number,
    required this.name,
  });

  final int number;
  final String name;
}

class ParsedStreamDetails {
  ParsedStreamDetails({
    this.videoCodec,
    this.videoAspect,
    this.videoWidth,
    this.videoHeight,
    this.durationInSeconds,
    this.stereoMode,
    this.audioCodec,
    this.audioLanguage,
    this.audioChannels,
    this.subtitleLanguage,
  });

  final String? videoCodec;
  final double? videoAspect;
  final int? videoWidth;
  final int? videoHeight;
  final int? durationInSeconds;
  final String? stereoMode;
  final String? audioCodec;
  final String? audioLanguage;
  final int? audioChannels;
  final String? subtitleLanguage;
}

class ParsedTvShowNfo {
  ParsedTvShowNfo({
    required this.rawXml,
    required this.title,
    this.sortTitle,
    this.originalTitle,
    this.showTitle,
    this.plot,
    this.outline,
    this.tagline,
    this.mpaa,
    this.certification,
    this.studio,
    this.genres = const [],
    this.tags = const [],
    this.premiered,
    this.year,
    this.status,
    this.runtime,
    this.userrating,
    this.top250,
    this.seasonCount,
    this.episodeCount,
    this.displaySeason,
    this.displayEpisode,
    this.playcount,
    this.lastPlayed,
    this.dateAdded,
    this.trailer,
    this.code,
    this.aired,
    this.kodiId,
    this.episodeGuideUrl,
    this.episodeGuideCache,
    this.ratings = const [],
    this.externalIds = const [],
    this.artwork = const [],
    this.credits = const [],
    this.namedSeasons = const [],
  });

  final String rawXml;
  final String title;
  final String? sortTitle;
  final String? originalTitle;
  final String? showTitle;
  final String? plot;
  final String? outline;
  final String? tagline;
  final String? mpaa;
  final String? certification;
  final String? studio;
  final List<String> genres;
  final List<String> tags;
  final DateTime? premiered;
  final int? year;
  final String? status;
  final int? runtime;
  final double? userrating;
  final int? top250;
  final int? seasonCount;
  final int? episodeCount;
  final int? displaySeason;
  final int? displayEpisode;
  final int? playcount;
  final DateTime? lastPlayed;
  final DateTime? dateAdded;
  final String? trailer;
  final String? code;
  final DateTime? aired;
  final String? kodiId;
  final String? episodeGuideUrl;
  final String? episodeGuideCache;
  final List<ParsedRating> ratings;
  final List<ParsedExternalId> externalIds;
  final List<ParsedArtwork> artwork;
  final List<ParsedCredit> credits;
  final List<ParsedNamedSeason> namedSeasons;
}

class ParsedEpisodeNfo {
  ParsedEpisodeNfo({
    required this.rawXml,
    required this.title,
    this.sortTitle,
    this.showTitle,
    this.plot,
    this.outline,
    this.tagline,
    this.mpaa,
    this.certification,
    this.studio,
    this.genres = const [],
    this.tags = const [],
    required this.season,
    required this.episodeNumber,
    this.displaySeason,
    this.displayEpisode,
    this.runtime,
    this.userrating,
    this.top250,
    this.playcount,
    this.lastPlayed,
    this.dateAdded,
    this.premiered,
    this.year,
    this.status,
    this.code,
    this.aired,
    this.trailer,
    this.kodiId,
    this.thumb,
    this.streamDetails,
    this.ratings = const [],
    this.externalIds = const [],
    this.artwork = const [],
    this.credits = const [],
  });

  final String rawXml;
  final String title;
  final String? sortTitle;
  final String? showTitle;
  final String? plot;
  final String? outline;
  final String? tagline;
  final String? mpaa;
  final String? certification;
  final String? studio;
  final List<String> genres;
  final List<String> tags;
  final int season;
  final int episodeNumber;
  final int? displaySeason;
  final int? displayEpisode;
  final int? runtime;
  final double? userrating;
  final int? top250;
  final int? playcount;
  final DateTime? lastPlayed;
  final DateTime? dateAdded;
  final DateTime? premiered;
  final int? year;
  final String? status;
  final String? code;
  final DateTime? aired;
  final String? trailer;
  final String? kodiId;
  final String? thumb;
  final ParsedStreamDetails? streamDetails;
  final List<ParsedRating> ratings;
  final List<ParsedExternalId> externalIds;
  final List<ParsedArtwork> artwork;
  final List<ParsedCredit> credits;
}

class ParsedMovieNfo {
  ParsedMovieNfo({
    required this.rawXml,
    required this.title,
    this.sortTitle,
    this.originalTitle,
    this.plot,
    this.outline,
    this.tagline,
    this.mpaa,
    this.certification,
    this.studio,
    this.genres = const [],
    this.countries = const [],
    this.tags = const [],
    this.setName,
    this.setOverview,
    this.setTmdbId,
    this.premiered,
    this.year,
    this.status,
    this.runtime,
    this.userrating,
    this.top250,
    this.playcount,
    this.lastPlayed,
    this.dateAdded,
    this.trailer,
    this.code,
    this.aired,
    this.kodiId,
    this.streamDetails,
    this.ratings = const [],
    this.externalIds = const [],
    this.artwork = const [],
    this.credits = const [],
  });

  final String rawXml;
  final String title;
  final String? sortTitle;
  final String? originalTitle;
  final String? plot;
  final String? outline;
  final String? tagline;
  final String? mpaa;
  final String? certification;
  final String? studio;
  final List<String> genres;
  final List<String> countries;
  final List<String> tags;
  final String? setName;
  final String? setOverview;
  final String? setTmdbId;
  final DateTime? premiered;
  final int? year;
  final String? status;
  final int? runtime;
  final double? userrating;
  final int? top250;
  final int? playcount;
  final DateTime? lastPlayed;
  final DateTime? dateAdded;
  final String? trailer;
  final String? code;
  final DateTime? aired;
  final String? kodiId;
  final ParsedStreamDetails? streamDetails;
  final List<ParsedRating> ratings;
  final List<ParsedExternalId> externalIds;
  final List<ParsedArtwork> artwork;
  final List<ParsedCredit> credits;
}

class ParsedMusicVideoNfo {
  ParsedMusicVideoNfo({
    required this.rawXml,
    required this.title,
    this.sortTitle,
    this.artists = const [],
    this.album,
    this.track,
    this.plot,
    this.outline,
    this.tagline,
    this.mpaa,
    this.certification,
    this.genres = const [],
    this.tags = const [],
    this.premiered,
    this.year,
    this.status,
    this.runtime,
    this.userrating,
    this.top250,
    this.playcount,
    this.lastPlayed,
    this.dateAdded,
    this.trailer,
    this.code,
    this.aired,
    this.kodiId,
    this.streamDetails,
    this.ratings = const [],
    this.externalIds = const [],
    this.artwork = const [],
    this.credits = const [],
  });

  final String rawXml;
  final String title;
  final String? sortTitle;
  final List<String> artists;
  final String? album;
  final int? track;
  final String? plot;
  final String? outline;
  final String? tagline;
  final String? mpaa;
  final String? certification;
  final List<String> genres;
  final List<String> tags;
  final DateTime? premiered;
  final int? year;
  final String? status;
  final int? runtime;
  final double? userrating;
  final int? top250;
  final int? playcount;
  final DateTime? lastPlayed;
  final DateTime? dateAdded;
  final String? trailer;
  final String? code;
  final DateTime? aired;
  final String? kodiId;
  final ParsedStreamDetails? streamDetails;
  final List<ParsedRating> ratings;
  final List<ParsedExternalId> externalIds;
  final List<ParsedArtwork> artwork;
  final List<ParsedCredit> credits;
}

class ParsedAlbumArtistCredit {
  ParsedAlbumArtistCredit({
    required this.artistName,
    this.musicBrainzArtistId,
    this.sortOrder = 0,
  });

  final String artistName;
  final String? musicBrainzArtistId;
  final int sortOrder;
}

class ParsedAlbumNfo {
  ParsedAlbumNfo({
    required this.rawXml,
    required this.title,
    this.genres = const [],
    this.styles = const [],
    this.moods = const [],
    this.themes = const [],
    this.compilation = false,
    this.boxset = false,
    this.review,
    this.albumType,
    this.releaseDate,
    this.label,
    this.rating,
    this.ratingMax,
    this.userrating,
    this.userratingMax,
    this.votes,
    this.year,
    this.musicBrainzAlbumId,
    this.artistCredits = const [],
    this.externalIds = const [],
    this.artwork = const [],
  });

  final String rawXml;
  final String title;
  final List<String> genres;
  final List<String> styles;
  final List<String> moods;
  final List<String> themes;
  final bool compilation;
  final bool boxset;
  final String? review;
  final String? albumType;
  final DateTime? releaseDate;
  final String? label;
  final double? rating;
  final double? ratingMax;
  final double? userrating;
  final double? userratingMax;
  final int? votes;
  final int? year;
  final String? musicBrainzAlbumId;
  final List<ParsedAlbumArtistCredit> artistCredits;
  final List<ParsedExternalId> externalIds;
  final List<ParsedArtwork> artwork;
}

class ParsedArtistNfo {
  ParsedArtistNfo({
    required this.rawXml,
    required this.name,
    this.sortName,
    this.artistType,
    this.gender,
    this.disambiguation,
    this.genres = const [],
    this.styles = const [],
    this.moods = const [],
    this.yearsActive = const [],
    this.born,
    this.formed,
    this.biography,
    this.died,
    this.disbanded,
    this.musicBrainzArtistId,
    this.externalIds = const [],
    this.artwork = const [],
  });

  final String rawXml;
  final String name;
  final String? sortName;
  final String? artistType;
  final String? gender;
  final String? disambiguation;
  final List<String> genres;
  final List<String> styles;
  final List<String> moods;
  final List<String> yearsActive;
  final String? born;
  final String? formed;
  final String? biography;
  final String? died;
  final String? disbanded;
  final String? musicBrainzArtistId;
  final List<ParsedExternalId> externalIds;
  final List<ParsedArtwork> artwork;
}
