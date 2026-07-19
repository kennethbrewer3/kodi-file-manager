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

abstract class Episode extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  Episode._({
    int? id,
    required this.tvShowId,
    required this.title,
    this.sortTitle,
    this.showTitle,
    this.plot,
    this.outline,
    this.tagline,
    this.mpaa,
    this.certification,
    this.studio,
    this.genres,
    this.tags,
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
    this.videoPath,
    this.nfoPath,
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
    required this.createdAt,
    required this.updatedAt,
  }) : super(id);

  factory Episode({
    int? id,
    required int tvShowId,
    required String title,
    String? sortTitle,
    String? showTitle,
    String? plot,
    String? outline,
    String? tagline,
    String? mpaa,
    String? certification,
    String? studio,
    List<String>? genres,
    List<String>? tags,
    required int season,
    required int episodeNumber,
    int? displaySeason,
    int? displayEpisode,
    int? runtime,
    double? userrating,
    int? top250,
    int? playcount,
    DateTime? lastPlayed,
    DateTime? dateAdded,
    DateTime? premiered,
    int? year,
    String? status,
    String? code,
    DateTime? aired,
    String? trailer,
    String? kodiId,
    String? thumb,
    String? videoPath,
    String? nfoPath,
    String? videoCodec,
    double? videoAspect,
    int? videoWidth,
    int? videoHeight,
    int? durationInSeconds,
    String? stereoMode,
    String? audioCodec,
    String? audioLanguage,
    int? audioChannels,
    String? subtitleLanguage,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _EpisodeImpl;

  factory Episode.fromJson(Map<String, dynamic> jsonSerialization) {
    return Episode(
      id: jsonSerialization['id'] as int?,
      tvShowId: jsonSerialization['tvShowId'] as int,
      title: jsonSerialization['title'] as String,
      sortTitle: jsonSerialization['sortTitle'] as String?,
      showTitle: jsonSerialization['showTitle'] as String?,
      plot: jsonSerialization['plot'] as String?,
      outline: jsonSerialization['outline'] as String?,
      tagline: jsonSerialization['tagline'] as String?,
      mpaa: jsonSerialization['mpaa'] as String?,
      certification: jsonSerialization['certification'] as String?,
      studio: jsonSerialization['studio'] as String?,
      genres: (jsonSerialization['genres'] as List?)
          ?.map((e) => e as String)
          .toList(),
      tags: (jsonSerialization['tags'] as List?)
          ?.map((e) => e as String)
          .toList(),
      season: jsonSerialization['season'] as int,
      episodeNumber: jsonSerialization['episodeNumber'] as int,
      displaySeason: jsonSerialization['displaySeason'] as int?,
      displayEpisode: jsonSerialization['displayEpisode'] as int?,
      runtime: jsonSerialization['runtime'] as int?,
      userrating: (jsonSerialization['userrating'] as num?)?.toDouble(),
      top250: jsonSerialization['top250'] as int?,
      playcount: jsonSerialization['playcount'] as int?,
      lastPlayed: jsonSerialization['lastPlayed'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['lastPlayed']),
      dateAdded: jsonSerialization['dateAdded'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['dateAdded']),
      premiered: jsonSerialization['premiered'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['premiered']),
      year: jsonSerialization['year'] as int?,
      status: jsonSerialization['status'] as String?,
      code: jsonSerialization['code'] as String?,
      aired: jsonSerialization['aired'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['aired']),
      trailer: jsonSerialization['trailer'] as String?,
      kodiId: jsonSerialization['kodiId'] as String?,
      thumb: jsonSerialization['thumb'] as String?,
      videoPath: jsonSerialization['videoPath'] as String?,
      nfoPath: jsonSerialization['nfoPath'] as String?,
      videoCodec: jsonSerialization['videoCodec'] as String?,
      videoAspect: (jsonSerialization['videoAspect'] as num?)?.toDouble(),
      videoWidth: jsonSerialization['videoWidth'] as int?,
      videoHeight: jsonSerialization['videoHeight'] as int?,
      durationInSeconds: jsonSerialization['durationInSeconds'] as int?,
      stereoMode: jsonSerialization['stereoMode'] as String?,
      audioCodec: jsonSerialization['audioCodec'] as String?,
      audioLanguage: jsonSerialization['audioLanguage'] as String?,
      audioChannels: jsonSerialization['audioChannels'] as int?,
      subtitleLanguage: jsonSerialization['subtitleLanguage'] as String?,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EpisodeTable();

  static const db = EpisodeRepository._();

  int tvShowId;

  String title;

  String? sortTitle;

  String? showTitle;

  String? plot;

  String? outline;

  String? tagline;

  String? mpaa;

  String? certification;

  String? studio;

  List<String>? genres;

  List<String>? tags;

  int season;

  int episodeNumber;

  int? displaySeason;

  int? displayEpisode;

  int? runtime;

  double? userrating;

  int? top250;

  int? playcount;

  DateTime? lastPlayed;

  DateTime? dateAdded;

  DateTime? premiered;

  int? year;

  String? status;

  String? code;

  DateTime? aired;

  String? trailer;

  String? kodiId;

  String? thumb;

  String? videoPath;

  String? nfoPath;

  String? videoCodec;

  double? videoAspect;

  int? videoWidth;

  int? videoHeight;

  int? durationInSeconds;

  String? stereoMode;

  String? audioCodec;

  String? audioLanguage;

  int? audioChannels;

  String? subtitleLanguage;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table get table => t;

  Episode copyWith({
    int? id,
    int? tvShowId,
    String? title,
    String? sortTitle,
    String? showTitle,
    String? plot,
    String? outline,
    String? tagline,
    String? mpaa,
    String? certification,
    String? studio,
    List<String>? genres,
    List<String>? tags,
    int? season,
    int? episodeNumber,
    int? displaySeason,
    int? displayEpisode,
    int? runtime,
    double? userrating,
    int? top250,
    int? playcount,
    DateTime? lastPlayed,
    DateTime? dateAdded,
    DateTime? premiered,
    int? year,
    String? status,
    String? code,
    DateTime? aired,
    String? trailer,
    String? kodiId,
    String? thumb,
    String? videoPath,
    String? nfoPath,
    String? videoCodec,
    double? videoAspect,
    int? videoWidth,
    int? videoHeight,
    int? durationInSeconds,
    String? stereoMode,
    String? audioCodec,
    String? audioLanguage,
    int? audioChannels,
    String? subtitleLanguage,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'tvShowId': tvShowId,
      'title': title,
      if (sortTitle != null) 'sortTitle': sortTitle,
      if (showTitle != null) 'showTitle': showTitle,
      if (plot != null) 'plot': plot,
      if (outline != null) 'outline': outline,
      if (tagline != null) 'tagline': tagline,
      if (mpaa != null) 'mpaa': mpaa,
      if (certification != null) 'certification': certification,
      if (studio != null) 'studio': studio,
      if (genres != null) 'genres': genres?.toJson(),
      if (tags != null) 'tags': tags?.toJson(),
      'season': season,
      'episodeNumber': episodeNumber,
      if (displaySeason != null) 'displaySeason': displaySeason,
      if (displayEpisode != null) 'displayEpisode': displayEpisode,
      if (runtime != null) 'runtime': runtime,
      if (userrating != null) 'userrating': userrating,
      if (top250 != null) 'top250': top250,
      if (playcount != null) 'playcount': playcount,
      if (lastPlayed != null) 'lastPlayed': lastPlayed?.toJson(),
      if (dateAdded != null) 'dateAdded': dateAdded?.toJson(),
      if (premiered != null) 'premiered': premiered?.toJson(),
      if (year != null) 'year': year,
      if (status != null) 'status': status,
      if (code != null) 'code': code,
      if (aired != null) 'aired': aired?.toJson(),
      if (trailer != null) 'trailer': trailer,
      if (kodiId != null) 'kodiId': kodiId,
      if (thumb != null) 'thumb': thumb,
      if (videoPath != null) 'videoPath': videoPath,
      if (nfoPath != null) 'nfoPath': nfoPath,
      if (videoCodec != null) 'videoCodec': videoCodec,
      if (videoAspect != null) 'videoAspect': videoAspect,
      if (videoWidth != null) 'videoWidth': videoWidth,
      if (videoHeight != null) 'videoHeight': videoHeight,
      if (durationInSeconds != null) 'durationInSeconds': durationInSeconds,
      if (stereoMode != null) 'stereoMode': stereoMode,
      if (audioCodec != null) 'audioCodec': audioCodec,
      if (audioLanguage != null) 'audioLanguage': audioLanguage,
      if (audioChannels != null) 'audioChannels': audioChannels,
      if (subtitleLanguage != null) 'subtitleLanguage': subtitleLanguage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'tvShowId': tvShowId,
      'title': title,
      if (sortTitle != null) 'sortTitle': sortTitle,
      if (showTitle != null) 'showTitle': showTitle,
      if (plot != null) 'plot': plot,
      if (outline != null) 'outline': outline,
      if (tagline != null) 'tagline': tagline,
      if (mpaa != null) 'mpaa': mpaa,
      if (certification != null) 'certification': certification,
      if (studio != null) 'studio': studio,
      if (genres != null) 'genres': genres?.toJson(),
      if (tags != null) 'tags': tags?.toJson(),
      'season': season,
      'episodeNumber': episodeNumber,
      if (displaySeason != null) 'displaySeason': displaySeason,
      if (displayEpisode != null) 'displayEpisode': displayEpisode,
      if (runtime != null) 'runtime': runtime,
      if (userrating != null) 'userrating': userrating,
      if (top250 != null) 'top250': top250,
      if (playcount != null) 'playcount': playcount,
      if (lastPlayed != null) 'lastPlayed': lastPlayed?.toJson(),
      if (dateAdded != null) 'dateAdded': dateAdded?.toJson(),
      if (premiered != null) 'premiered': premiered?.toJson(),
      if (year != null) 'year': year,
      if (status != null) 'status': status,
      if (code != null) 'code': code,
      if (aired != null) 'aired': aired?.toJson(),
      if (trailer != null) 'trailer': trailer,
      if (kodiId != null) 'kodiId': kodiId,
      if (thumb != null) 'thumb': thumb,
      if (videoPath != null) 'videoPath': videoPath,
      if (nfoPath != null) 'nfoPath': nfoPath,
      if (videoCodec != null) 'videoCodec': videoCodec,
      if (videoAspect != null) 'videoAspect': videoAspect,
      if (videoWidth != null) 'videoWidth': videoWidth,
      if (videoHeight != null) 'videoHeight': videoHeight,
      if (durationInSeconds != null) 'durationInSeconds': durationInSeconds,
      if (stereoMode != null) 'stereoMode': stereoMode,
      if (audioCodec != null) 'audioCodec': audioCodec,
      if (audioLanguage != null) 'audioLanguage': audioLanguage,
      if (audioChannels != null) 'audioChannels': audioChannels,
      if (subtitleLanguage != null) 'subtitleLanguage': subtitleLanguage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EpisodeInclude include() {
    return EpisodeInclude._();
  }

  static EpisodeIncludeList includeList({
    _i1.WhereExpressionBuilder<EpisodeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<EpisodeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<EpisodeTable>? orderByList,
    EpisodeInclude? include,
  }) {
    return EpisodeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Episode.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Episode.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EpisodeImpl extends Episode {
  _EpisodeImpl({
    int? id,
    required int tvShowId,
    required String title,
    String? sortTitle,
    String? showTitle,
    String? plot,
    String? outline,
    String? tagline,
    String? mpaa,
    String? certification,
    String? studio,
    List<String>? genres,
    List<String>? tags,
    required int season,
    required int episodeNumber,
    int? displaySeason,
    int? displayEpisode,
    int? runtime,
    double? userrating,
    int? top250,
    int? playcount,
    DateTime? lastPlayed,
    DateTime? dateAdded,
    DateTime? premiered,
    int? year,
    String? status,
    String? code,
    DateTime? aired,
    String? trailer,
    String? kodiId,
    String? thumb,
    String? videoPath,
    String? nfoPath,
    String? videoCodec,
    double? videoAspect,
    int? videoWidth,
    int? videoHeight,
    int? durationInSeconds,
    String? stereoMode,
    String? audioCodec,
    String? audioLanguage,
    int? audioChannels,
    String? subtitleLanguage,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          tvShowId: tvShowId,
          title: title,
          sortTitle: sortTitle,
          showTitle: showTitle,
          plot: plot,
          outline: outline,
          tagline: tagline,
          mpaa: mpaa,
          certification: certification,
          studio: studio,
          genres: genres,
          tags: tags,
          season: season,
          episodeNumber: episodeNumber,
          displaySeason: displaySeason,
          displayEpisode: displayEpisode,
          runtime: runtime,
          userrating: userrating,
          top250: top250,
          playcount: playcount,
          lastPlayed: lastPlayed,
          dateAdded: dateAdded,
          premiered: premiered,
          year: year,
          status: status,
          code: code,
          aired: aired,
          trailer: trailer,
          kodiId: kodiId,
          thumb: thumb,
          videoPath: videoPath,
          nfoPath: nfoPath,
          videoCodec: videoCodec,
          videoAspect: videoAspect,
          videoWidth: videoWidth,
          videoHeight: videoHeight,
          durationInSeconds: durationInSeconds,
          stereoMode: stereoMode,
          audioCodec: audioCodec,
          audioLanguage: audioLanguage,
          audioChannels: audioChannels,
          subtitleLanguage: subtitleLanguage,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  @override
  Episode copyWith({
    Object? id = _Undefined,
    int? tvShowId,
    String? title,
    Object? sortTitle = _Undefined,
    Object? showTitle = _Undefined,
    Object? plot = _Undefined,
    Object? outline = _Undefined,
    Object? tagline = _Undefined,
    Object? mpaa = _Undefined,
    Object? certification = _Undefined,
    Object? studio = _Undefined,
    Object? genres = _Undefined,
    Object? tags = _Undefined,
    int? season,
    int? episodeNumber,
    Object? displaySeason = _Undefined,
    Object? displayEpisode = _Undefined,
    Object? runtime = _Undefined,
    Object? userrating = _Undefined,
    Object? top250 = _Undefined,
    Object? playcount = _Undefined,
    Object? lastPlayed = _Undefined,
    Object? dateAdded = _Undefined,
    Object? premiered = _Undefined,
    Object? year = _Undefined,
    Object? status = _Undefined,
    Object? code = _Undefined,
    Object? aired = _Undefined,
    Object? trailer = _Undefined,
    Object? kodiId = _Undefined,
    Object? thumb = _Undefined,
    Object? videoPath = _Undefined,
    Object? nfoPath = _Undefined,
    Object? videoCodec = _Undefined,
    Object? videoAspect = _Undefined,
    Object? videoWidth = _Undefined,
    Object? videoHeight = _Undefined,
    Object? durationInSeconds = _Undefined,
    Object? stereoMode = _Undefined,
    Object? audioCodec = _Undefined,
    Object? audioLanguage = _Undefined,
    Object? audioChannels = _Undefined,
    Object? subtitleLanguage = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Episode(
      id: id is int? ? id : this.id,
      tvShowId: tvShowId ?? this.tvShowId,
      title: title ?? this.title,
      sortTitle: sortTitle is String? ? sortTitle : this.sortTitle,
      showTitle: showTitle is String? ? showTitle : this.showTitle,
      plot: plot is String? ? plot : this.plot,
      outline: outline is String? ? outline : this.outline,
      tagline: tagline is String? ? tagline : this.tagline,
      mpaa: mpaa is String? ? mpaa : this.mpaa,
      certification:
          certification is String? ? certification : this.certification,
      studio: studio is String? ? studio : this.studio,
      genres: genres is List<String>?
          ? genres
          : this.genres?.map((e0) => e0).toList(),
      tags: tags is List<String>? ? tags : this.tags?.map((e0) => e0).toList(),
      season: season ?? this.season,
      episodeNumber: episodeNumber ?? this.episodeNumber,
      displaySeason: displaySeason is int? ? displaySeason : this.displaySeason,
      displayEpisode:
          displayEpisode is int? ? displayEpisode : this.displayEpisode,
      runtime: runtime is int? ? runtime : this.runtime,
      userrating: userrating is double? ? userrating : this.userrating,
      top250: top250 is int? ? top250 : this.top250,
      playcount: playcount is int? ? playcount : this.playcount,
      lastPlayed: lastPlayed is DateTime? ? lastPlayed : this.lastPlayed,
      dateAdded: dateAdded is DateTime? ? dateAdded : this.dateAdded,
      premiered: premiered is DateTime? ? premiered : this.premiered,
      year: year is int? ? year : this.year,
      status: status is String? ? status : this.status,
      code: code is String? ? code : this.code,
      aired: aired is DateTime? ? aired : this.aired,
      trailer: trailer is String? ? trailer : this.trailer,
      kodiId: kodiId is String? ? kodiId : this.kodiId,
      thumb: thumb is String? ? thumb : this.thumb,
      videoPath: videoPath is String? ? videoPath : this.videoPath,
      nfoPath: nfoPath is String? ? nfoPath : this.nfoPath,
      videoCodec: videoCodec is String? ? videoCodec : this.videoCodec,
      videoAspect: videoAspect is double? ? videoAspect : this.videoAspect,
      videoWidth: videoWidth is int? ? videoWidth : this.videoWidth,
      videoHeight: videoHeight is int? ? videoHeight : this.videoHeight,
      durationInSeconds: durationInSeconds is int?
          ? durationInSeconds
          : this.durationInSeconds,
      stereoMode: stereoMode is String? ? stereoMode : this.stereoMode,
      audioCodec: audioCodec is String? ? audioCodec : this.audioCodec,
      audioLanguage:
          audioLanguage is String? ? audioLanguage : this.audioLanguage,
      audioChannels: audioChannels is int? ? audioChannels : this.audioChannels,
      subtitleLanguage: subtitleLanguage is String?
          ? subtitleLanguage
          : this.subtitleLanguage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EpisodeTable extends _i1.Table {
  EpisodeTable({super.tableRelation}) : super(tableName: 'episode') {
    tvShowId = _i1.ColumnInt(
      'tvShowId',
      this,
    );
    title = _i1.ColumnString(
      'title',
      this,
    );
    sortTitle = _i1.ColumnString(
      'sortTitle',
      this,
    );
    showTitle = _i1.ColumnString(
      'showTitle',
      this,
    );
    plot = _i1.ColumnString(
      'plot',
      this,
    );
    outline = _i1.ColumnString(
      'outline',
      this,
    );
    tagline = _i1.ColumnString(
      'tagline',
      this,
    );
    mpaa = _i1.ColumnString(
      'mpaa',
      this,
    );
    certification = _i1.ColumnString(
      'certification',
      this,
    );
    studio = _i1.ColumnString(
      'studio',
      this,
    );
    genres = _i1.ColumnSerializable(
      'genres',
      this,
    );
    tags = _i1.ColumnSerializable(
      'tags',
      this,
    );
    season = _i1.ColumnInt(
      'season',
      this,
    );
    episodeNumber = _i1.ColumnInt(
      'episodeNumber',
      this,
    );
    displaySeason = _i1.ColumnInt(
      'displaySeason',
      this,
    );
    displayEpisode = _i1.ColumnInt(
      'displayEpisode',
      this,
    );
    runtime = _i1.ColumnInt(
      'runtime',
      this,
    );
    userrating = _i1.ColumnDouble(
      'userrating',
      this,
    );
    top250 = _i1.ColumnInt(
      'top250',
      this,
    );
    playcount = _i1.ColumnInt(
      'playcount',
      this,
    );
    lastPlayed = _i1.ColumnDateTime(
      'lastPlayed',
      this,
    );
    dateAdded = _i1.ColumnDateTime(
      'dateAdded',
      this,
    );
    premiered = _i1.ColumnDateTime(
      'premiered',
      this,
    );
    year = _i1.ColumnInt(
      'year',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    code = _i1.ColumnString(
      'code',
      this,
    );
    aired = _i1.ColumnDateTime(
      'aired',
      this,
    );
    trailer = _i1.ColumnString(
      'trailer',
      this,
    );
    kodiId = _i1.ColumnString(
      'kodiId',
      this,
    );
    thumb = _i1.ColumnString(
      'thumb',
      this,
    );
    videoPath = _i1.ColumnString(
      'videoPath',
      this,
    );
    nfoPath = _i1.ColumnString(
      'nfoPath',
      this,
    );
    videoCodec = _i1.ColumnString(
      'videoCodec',
      this,
    );
    videoAspect = _i1.ColumnDouble(
      'videoAspect',
      this,
    );
    videoWidth = _i1.ColumnInt(
      'videoWidth',
      this,
    );
    videoHeight = _i1.ColumnInt(
      'videoHeight',
      this,
    );
    durationInSeconds = _i1.ColumnInt(
      'durationInSeconds',
      this,
    );
    stereoMode = _i1.ColumnString(
      'stereoMode',
      this,
    );
    audioCodec = _i1.ColumnString(
      'audioCodec',
      this,
    );
    audioLanguage = _i1.ColumnString(
      'audioLanguage',
      this,
    );
    audioChannels = _i1.ColumnInt(
      'audioChannels',
      this,
    );
    subtitleLanguage = _i1.ColumnString(
      'subtitleLanguage',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final _i1.ColumnInt tvShowId;

  late final _i1.ColumnString title;

  late final _i1.ColumnString sortTitle;

  late final _i1.ColumnString showTitle;

  late final _i1.ColumnString plot;

  late final _i1.ColumnString outline;

  late final _i1.ColumnString tagline;

  late final _i1.ColumnString mpaa;

  late final _i1.ColumnString certification;

  late final _i1.ColumnString studio;

  late final _i1.ColumnSerializable genres;

  late final _i1.ColumnSerializable tags;

  late final _i1.ColumnInt season;

  late final _i1.ColumnInt episodeNumber;

  late final _i1.ColumnInt displaySeason;

  late final _i1.ColumnInt displayEpisode;

  late final _i1.ColumnInt runtime;

  late final _i1.ColumnDouble userrating;

  late final _i1.ColumnInt top250;

  late final _i1.ColumnInt playcount;

  late final _i1.ColumnDateTime lastPlayed;

  late final _i1.ColumnDateTime dateAdded;

  late final _i1.ColumnDateTime premiered;

  late final _i1.ColumnInt year;

  late final _i1.ColumnString status;

  late final _i1.ColumnString code;

  late final _i1.ColumnDateTime aired;

  late final _i1.ColumnString trailer;

  late final _i1.ColumnString kodiId;

  late final _i1.ColumnString thumb;

  late final _i1.ColumnString videoPath;

  late final _i1.ColumnString nfoPath;

  late final _i1.ColumnString videoCodec;

  late final _i1.ColumnDouble videoAspect;

  late final _i1.ColumnInt videoWidth;

  late final _i1.ColumnInt videoHeight;

  late final _i1.ColumnInt durationInSeconds;

  late final _i1.ColumnString stereoMode;

  late final _i1.ColumnString audioCodec;

  late final _i1.ColumnString audioLanguage;

  late final _i1.ColumnInt audioChannels;

  late final _i1.ColumnString subtitleLanguage;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        tvShowId,
        title,
        sortTitle,
        showTitle,
        plot,
        outline,
        tagline,
        mpaa,
        certification,
        studio,
        genres,
        tags,
        season,
        episodeNumber,
        displaySeason,
        displayEpisode,
        runtime,
        userrating,
        top250,
        playcount,
        lastPlayed,
        dateAdded,
        premiered,
        year,
        status,
        code,
        aired,
        trailer,
        kodiId,
        thumb,
        videoPath,
        nfoPath,
        videoCodec,
        videoAspect,
        videoWidth,
        videoHeight,
        durationInSeconds,
        stereoMode,
        audioCodec,
        audioLanguage,
        audioChannels,
        subtitleLanguage,
        createdAt,
        updatedAt,
      ];
}

class EpisodeInclude extends _i1.IncludeObject {
  EpisodeInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => Episode.t;
}

class EpisodeIncludeList extends _i1.IncludeList {
  EpisodeIncludeList._({
    _i1.WhereExpressionBuilder<EpisodeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Episode.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Episode.t;
}

class EpisodeRepository {
  const EpisodeRepository._();

  Future<List<Episode>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<EpisodeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<EpisodeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<EpisodeTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Episode>(
      where: where?.call(Episode.t),
      orderBy: orderBy?.call(Episode.t),
      orderByList: orderByList?.call(Episode.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Episode?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<EpisodeTable>? where,
    int? offset,
    _i1.OrderByBuilder<EpisodeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<EpisodeTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Episode>(
      where: where?.call(Episode.t),
      orderBy: orderBy?.call(Episode.t),
      orderByList: orderByList?.call(Episode.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Episode?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Episode>(
      id,
      transaction: transaction,
    );
  }

  Future<List<Episode>> insert(
    _i1.Session session,
    List<Episode> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Episode>(
      rows,
      transaction: transaction,
    );
  }

  Future<Episode> insertRow(
    _i1.Session session,
    Episode row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Episode>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Episode>> update(
    _i1.Session session,
    List<Episode> rows, {
    _i1.ColumnSelections<EpisodeTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Episode>(
      rows,
      columns: columns?.call(Episode.t),
      transaction: transaction,
    );
  }

  Future<Episode> updateRow(
    _i1.Session session,
    Episode row, {
    _i1.ColumnSelections<EpisodeTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Episode>(
      row,
      columns: columns?.call(Episode.t),
      transaction: transaction,
    );
  }

  Future<List<Episode>> delete(
    _i1.Session session,
    List<Episode> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Episode>(
      rows,
      transaction: transaction,
    );
  }

  Future<Episode> deleteRow(
    _i1.Session session,
    Episode row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Episode>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Episode>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<EpisodeTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Episode>(
      where: where(Episode.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<EpisodeTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Episode>(
      where: where?.call(Episode.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
