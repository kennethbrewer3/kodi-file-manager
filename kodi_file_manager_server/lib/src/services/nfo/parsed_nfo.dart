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

  /// actor | director | writer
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
    this.originalTitle,
    this.showTitle,
    this.plot,
    this.outline,
    this.tagline,
    this.mpaa,
    this.studio,
    this.genres = const [],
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
  final String? originalTitle;
  final String? showTitle;
  final String? plot;
  final String? outline;
  final String? tagline;
  final String? mpaa;
  final String? studio;
  final List<String> genres;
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
    this.showTitle,
    this.plot,
    this.outline,
    this.tagline,
    this.mpaa,
    this.studio,
    this.genres = const [],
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
  final String? showTitle;
  final String? plot;
  final String? outline;
  final String? tagline;
  final String? mpaa;
  final String? studio;
  final List<String> genres;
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
    this.originalTitle,
    this.plot,
    this.outline,
    this.tagline,
    this.mpaa,
    this.studio,
    this.genres = const [],
    this.countries = const [],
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
  final String? originalTitle;
  final String? plot;
  final String? outline;
  final String? tagline;
  final String? mpaa;
  final String? studio;
  final List<String> genres;
  final List<String> countries;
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
