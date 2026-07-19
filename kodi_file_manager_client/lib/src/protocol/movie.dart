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

abstract class Movie implements _i1.SerializableModel {
  Movie._({
    this.id,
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
  });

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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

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
