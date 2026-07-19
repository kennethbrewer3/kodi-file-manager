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

abstract class Movie extends _i1.TableRow implements _i1.ProtocolSerialization {
  Movie._({
    int? id,
    required this.title,
    this.sortTitle,
    this.originalTitle,
    this.plot,
    this.outline,
    this.tagline,
    this.mpaa,
    this.certification,
    this.studio,
    this.genres,
    this.countries,
    this.tags,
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
    this.nfoPath,
    this.directoryPath,
    this.videoPath,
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

  factory Movie({
    int? id,
    required String title,
    String? sortTitle,
    String? originalTitle,
    String? plot,
    String? outline,
    String? tagline,
    String? mpaa,
    String? certification,
    String? studio,
    List<String>? genres,
    List<String>? countries,
    List<String>? tags,
    String? setName,
    String? setOverview,
    String? setTmdbId,
    DateTime? premiered,
    int? year,
    String? status,
    int? runtime,
    double? userrating,
    int? top250,
    int? playcount,
    DateTime? lastPlayed,
    DateTime? dateAdded,
    String? trailer,
    String? code,
    DateTime? aired,
    String? kodiId,
    String? nfoPath,
    String? directoryPath,
    String? videoPath,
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
  }) = _MovieImpl;

  factory Movie.fromJson(Map<String, dynamic> jsonSerialization) {
    return Movie(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      sortTitle: jsonSerialization['sortTitle'] as String?,
      originalTitle: jsonSerialization['originalTitle'] as String?,
      plot: jsonSerialization['plot'] as String?,
      outline: jsonSerialization['outline'] as String?,
      tagline: jsonSerialization['tagline'] as String?,
      mpaa: jsonSerialization['mpaa'] as String?,
      certification: jsonSerialization['certification'] as String?,
      studio: jsonSerialization['studio'] as String?,
      genres: (jsonSerialization['genres'] as List?)
          ?.map((e) => e as String)
          .toList(),
      countries: (jsonSerialization['countries'] as List?)
          ?.map((e) => e as String)
          .toList(),
      tags: (jsonSerialization['tags'] as List?)
          ?.map((e) => e as String)
          .toList(),
      setName: jsonSerialization['setName'] as String?,
      setOverview: jsonSerialization['setOverview'] as String?,
      setTmdbId: jsonSerialization['setTmdbId'] as String?,
      premiered: jsonSerialization['premiered'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['premiered']),
      year: jsonSerialization['year'] as int?,
      status: jsonSerialization['status'] as String?,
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
      trailer: jsonSerialization['trailer'] as String?,
      code: jsonSerialization['code'] as String?,
      aired: jsonSerialization['aired'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['aired']),
      kodiId: jsonSerialization['kodiId'] as String?,
      nfoPath: jsonSerialization['nfoPath'] as String?,
      directoryPath: jsonSerialization['directoryPath'] as String?,
      videoPath: jsonSerialization['videoPath'] as String?,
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

  static final t = MovieTable();

  static const db = MovieRepository._();

  String title;

  String? sortTitle;

  String? originalTitle;

  String? plot;

  String? outline;

  String? tagline;

  String? mpaa;

  String? certification;

  String? studio;

  List<String>? genres;

  List<String>? countries;

  List<String>? tags;

  String? setName;

  String? setOverview;

  String? setTmdbId;

  DateTime? premiered;

  int? year;

  String? status;

  int? runtime;

  double? userrating;

  int? top250;

  int? playcount;

  DateTime? lastPlayed;

  DateTime? dateAdded;

  String? trailer;

  String? code;

  DateTime? aired;

  String? kodiId;

  String? nfoPath;

  String? directoryPath;

  String? videoPath;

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

  Movie copyWith({
    int? id,
    String? title,
    String? sortTitle,
    String? originalTitle,
    String? plot,
    String? outline,
    String? tagline,
    String? mpaa,
    String? certification,
    String? studio,
    List<String>? genres,
    List<String>? countries,
    List<String>? tags,
    String? setName,
    String? setOverview,
    String? setTmdbId,
    DateTime? premiered,
    int? year,
    String? status,
    int? runtime,
    double? userrating,
    int? top250,
    int? playcount,
    DateTime? lastPlayed,
    DateTime? dateAdded,
    String? trailer,
    String? code,
    DateTime? aired,
    String? kodiId,
    String? nfoPath,
    String? directoryPath,
    String? videoPath,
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
      'title': title,
      if (sortTitle != null) 'sortTitle': sortTitle,
      if (originalTitle != null) 'originalTitle': originalTitle,
      if (plot != null) 'plot': plot,
      if (outline != null) 'outline': outline,
      if (tagline != null) 'tagline': tagline,
      if (mpaa != null) 'mpaa': mpaa,
      if (certification != null) 'certification': certification,
      if (studio != null) 'studio': studio,
      if (genres != null) 'genres': genres?.toJson(),
      if (countries != null) 'countries': countries?.toJson(),
      if (tags != null) 'tags': tags?.toJson(),
      if (setName != null) 'setName': setName,
      if (setOverview != null) 'setOverview': setOverview,
      if (setTmdbId != null) 'setTmdbId': setTmdbId,
      if (premiered != null) 'premiered': premiered?.toJson(),
      if (year != null) 'year': year,
      if (status != null) 'status': status,
      if (runtime != null) 'runtime': runtime,
      if (userrating != null) 'userrating': userrating,
      if (top250 != null) 'top250': top250,
      if (playcount != null) 'playcount': playcount,
      if (lastPlayed != null) 'lastPlayed': lastPlayed?.toJson(),
      if (dateAdded != null) 'dateAdded': dateAdded?.toJson(),
      if (trailer != null) 'trailer': trailer,
      if (code != null) 'code': code,
      if (aired != null) 'aired': aired?.toJson(),
      if (kodiId != null) 'kodiId': kodiId,
      if (nfoPath != null) 'nfoPath': nfoPath,
      if (directoryPath != null) 'directoryPath': directoryPath,
      if (videoPath != null) 'videoPath': videoPath,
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
      'title': title,
      if (sortTitle != null) 'sortTitle': sortTitle,
      if (originalTitle != null) 'originalTitle': originalTitle,
      if (plot != null) 'plot': plot,
      if (outline != null) 'outline': outline,
      if (tagline != null) 'tagline': tagline,
      if (mpaa != null) 'mpaa': mpaa,
      if (certification != null) 'certification': certification,
      if (studio != null) 'studio': studio,
      if (genres != null) 'genres': genres?.toJson(),
      if (countries != null) 'countries': countries?.toJson(),
      if (tags != null) 'tags': tags?.toJson(),
      if (setName != null) 'setName': setName,
      if (setOverview != null) 'setOverview': setOverview,
      if (setTmdbId != null) 'setTmdbId': setTmdbId,
      if (premiered != null) 'premiered': premiered?.toJson(),
      if (year != null) 'year': year,
      if (status != null) 'status': status,
      if (runtime != null) 'runtime': runtime,
      if (userrating != null) 'userrating': userrating,
      if (top250 != null) 'top250': top250,
      if (playcount != null) 'playcount': playcount,
      if (lastPlayed != null) 'lastPlayed': lastPlayed?.toJson(),
      if (dateAdded != null) 'dateAdded': dateAdded?.toJson(),
      if (trailer != null) 'trailer': trailer,
      if (code != null) 'code': code,
      if (aired != null) 'aired': aired?.toJson(),
      if (kodiId != null) 'kodiId': kodiId,
      if (nfoPath != null) 'nfoPath': nfoPath,
      if (directoryPath != null) 'directoryPath': directoryPath,
      if (videoPath != null) 'videoPath': videoPath,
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

  static MovieInclude include() {
    return MovieInclude._();
  }

  static MovieIncludeList includeList({
    _i1.WhereExpressionBuilder<MovieTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MovieTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MovieTable>? orderByList,
    MovieInclude? include,
  }) {
    return MovieIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Movie.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Movie.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MovieImpl extends Movie {
  _MovieImpl({
    int? id,
    required String title,
    String? sortTitle,
    String? originalTitle,
    String? plot,
    String? outline,
    String? tagline,
    String? mpaa,
    String? certification,
    String? studio,
    List<String>? genres,
    List<String>? countries,
    List<String>? tags,
    String? setName,
    String? setOverview,
    String? setTmdbId,
    DateTime? premiered,
    int? year,
    String? status,
    int? runtime,
    double? userrating,
    int? top250,
    int? playcount,
    DateTime? lastPlayed,
    DateTime? dateAdded,
    String? trailer,
    String? code,
    DateTime? aired,
    String? kodiId,
    String? nfoPath,
    String? directoryPath,
    String? videoPath,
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
          title: title,
          sortTitle: sortTitle,
          originalTitle: originalTitle,
          plot: plot,
          outline: outline,
          tagline: tagline,
          mpaa: mpaa,
          certification: certification,
          studio: studio,
          genres: genres,
          countries: countries,
          tags: tags,
          setName: setName,
          setOverview: setOverview,
          setTmdbId: setTmdbId,
          premiered: premiered,
          year: year,
          status: status,
          runtime: runtime,
          userrating: userrating,
          top250: top250,
          playcount: playcount,
          lastPlayed: lastPlayed,
          dateAdded: dateAdded,
          trailer: trailer,
          code: code,
          aired: aired,
          kodiId: kodiId,
          nfoPath: nfoPath,
          directoryPath: directoryPath,
          videoPath: videoPath,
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
  Movie copyWith({
    Object? id = _Undefined,
    String? title,
    Object? sortTitle = _Undefined,
    Object? originalTitle = _Undefined,
    Object? plot = _Undefined,
    Object? outline = _Undefined,
    Object? tagline = _Undefined,
    Object? mpaa = _Undefined,
    Object? certification = _Undefined,
    Object? studio = _Undefined,
    Object? genres = _Undefined,
    Object? countries = _Undefined,
    Object? tags = _Undefined,
    Object? setName = _Undefined,
    Object? setOverview = _Undefined,
    Object? setTmdbId = _Undefined,
    Object? premiered = _Undefined,
    Object? year = _Undefined,
    Object? status = _Undefined,
    Object? runtime = _Undefined,
    Object? userrating = _Undefined,
    Object? top250 = _Undefined,
    Object? playcount = _Undefined,
    Object? lastPlayed = _Undefined,
    Object? dateAdded = _Undefined,
    Object? trailer = _Undefined,
    Object? code = _Undefined,
    Object? aired = _Undefined,
    Object? kodiId = _Undefined,
    Object? nfoPath = _Undefined,
    Object? directoryPath = _Undefined,
    Object? videoPath = _Undefined,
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
    return Movie(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      sortTitle: sortTitle is String? ? sortTitle : this.sortTitle,
      originalTitle:
          originalTitle is String? ? originalTitle : this.originalTitle,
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
      countries: countries is List<String>?
          ? countries
          : this.countries?.map((e0) => e0).toList(),
      tags: tags is List<String>? ? tags : this.tags?.map((e0) => e0).toList(),
      setName: setName is String? ? setName : this.setName,
      setOverview: setOverview is String? ? setOverview : this.setOverview,
      setTmdbId: setTmdbId is String? ? setTmdbId : this.setTmdbId,
      premiered: premiered is DateTime? ? premiered : this.premiered,
      year: year is int? ? year : this.year,
      status: status is String? ? status : this.status,
      runtime: runtime is int? ? runtime : this.runtime,
      userrating: userrating is double? ? userrating : this.userrating,
      top250: top250 is int? ? top250 : this.top250,
      playcount: playcount is int? ? playcount : this.playcount,
      lastPlayed: lastPlayed is DateTime? ? lastPlayed : this.lastPlayed,
      dateAdded: dateAdded is DateTime? ? dateAdded : this.dateAdded,
      trailer: trailer is String? ? trailer : this.trailer,
      code: code is String? ? code : this.code,
      aired: aired is DateTime? ? aired : this.aired,
      kodiId: kodiId is String? ? kodiId : this.kodiId,
      nfoPath: nfoPath is String? ? nfoPath : this.nfoPath,
      directoryPath:
          directoryPath is String? ? directoryPath : this.directoryPath,
      videoPath: videoPath is String? ? videoPath : this.videoPath,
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

class MovieTable extends _i1.Table {
  MovieTable({super.tableRelation}) : super(tableName: 'movie') {
    title = _i1.ColumnString(
      'title',
      this,
    );
    sortTitle = _i1.ColumnString(
      'sortTitle',
      this,
    );
    originalTitle = _i1.ColumnString(
      'originalTitle',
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
    countries = _i1.ColumnSerializable(
      'countries',
      this,
    );
    tags = _i1.ColumnSerializable(
      'tags',
      this,
    );
    setName = _i1.ColumnString(
      'setName',
      this,
    );
    setOverview = _i1.ColumnString(
      'setOverview',
      this,
    );
    setTmdbId = _i1.ColumnString(
      'setTmdbId',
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
    trailer = _i1.ColumnString(
      'trailer',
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
    kodiId = _i1.ColumnString(
      'kodiId',
      this,
    );
    nfoPath = _i1.ColumnString(
      'nfoPath',
      this,
    );
    directoryPath = _i1.ColumnString(
      'directoryPath',
      this,
    );
    videoPath = _i1.ColumnString(
      'videoPath',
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

  late final _i1.ColumnString title;

  late final _i1.ColumnString sortTitle;

  late final _i1.ColumnString originalTitle;

  late final _i1.ColumnString plot;

  late final _i1.ColumnString outline;

  late final _i1.ColumnString tagline;

  late final _i1.ColumnString mpaa;

  late final _i1.ColumnString certification;

  late final _i1.ColumnString studio;

  late final _i1.ColumnSerializable genres;

  late final _i1.ColumnSerializable countries;

  late final _i1.ColumnSerializable tags;

  late final _i1.ColumnString setName;

  late final _i1.ColumnString setOverview;

  late final _i1.ColumnString setTmdbId;

  late final _i1.ColumnDateTime premiered;

  late final _i1.ColumnInt year;

  late final _i1.ColumnString status;

  late final _i1.ColumnInt runtime;

  late final _i1.ColumnDouble userrating;

  late final _i1.ColumnInt top250;

  late final _i1.ColumnInt playcount;

  late final _i1.ColumnDateTime lastPlayed;

  late final _i1.ColumnDateTime dateAdded;

  late final _i1.ColumnString trailer;

  late final _i1.ColumnString code;

  late final _i1.ColumnDateTime aired;

  late final _i1.ColumnString kodiId;

  late final _i1.ColumnString nfoPath;

  late final _i1.ColumnString directoryPath;

  late final _i1.ColumnString videoPath;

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
        title,
        sortTitle,
        originalTitle,
        plot,
        outline,
        tagline,
        mpaa,
        certification,
        studio,
        genres,
        countries,
        tags,
        setName,
        setOverview,
        setTmdbId,
        premiered,
        year,
        status,
        runtime,
        userrating,
        top250,
        playcount,
        lastPlayed,
        dateAdded,
        trailer,
        code,
        aired,
        kodiId,
        nfoPath,
        directoryPath,
        videoPath,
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

class MovieInclude extends _i1.IncludeObject {
  MovieInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => Movie.t;
}

class MovieIncludeList extends _i1.IncludeList {
  MovieIncludeList._({
    _i1.WhereExpressionBuilder<MovieTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Movie.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Movie.t;
}

class MovieRepository {
  const MovieRepository._();

  Future<List<Movie>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MovieTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MovieTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MovieTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Movie>(
      where: where?.call(Movie.t),
      orderBy: orderBy?.call(Movie.t),
      orderByList: orderByList?.call(Movie.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Movie?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MovieTable>? where,
    int? offset,
    _i1.OrderByBuilder<MovieTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MovieTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Movie>(
      where: where?.call(Movie.t),
      orderBy: orderBy?.call(Movie.t),
      orderByList: orderByList?.call(Movie.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Movie?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Movie>(
      id,
      transaction: transaction,
    );
  }

  Future<List<Movie>> insert(
    _i1.Session session,
    List<Movie> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Movie>(
      rows,
      transaction: transaction,
    );
  }

  Future<Movie> insertRow(
    _i1.Session session,
    Movie row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Movie>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Movie>> update(
    _i1.Session session,
    List<Movie> rows, {
    _i1.ColumnSelections<MovieTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Movie>(
      rows,
      columns: columns?.call(Movie.t),
      transaction: transaction,
    );
  }

  Future<Movie> updateRow(
    _i1.Session session,
    Movie row, {
    _i1.ColumnSelections<MovieTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Movie>(
      row,
      columns: columns?.call(Movie.t),
      transaction: transaction,
    );
  }

  Future<List<Movie>> delete(
    _i1.Session session,
    List<Movie> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Movie>(
      rows,
      transaction: transaction,
    );
  }

  Future<Movie> deleteRow(
    _i1.Session session,
    Movie row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Movie>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Movie>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<MovieTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Movie>(
      where: where(Movie.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MovieTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Movie>(
      where: where?.call(Movie.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
