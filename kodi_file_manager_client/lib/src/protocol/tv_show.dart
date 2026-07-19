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

abstract class TvShow implements _i1.SerializableModel {
  TvShow._({
    this.id,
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
    this.genres,
    this.tags,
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
    this.nfoPath,
    this.directoryPath,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TvShow({
    int? id,
    required String title,
    String? sortTitle,
    String? originalTitle,
    String? showTitle,
    String? plot,
    String? outline,
    String? tagline,
    String? mpaa,
    String? certification,
    String? studio,
    List<String>? genres,
    List<String>? tags,
    DateTime? premiered,
    int? year,
    String? status,
    int? runtime,
    double? userrating,
    int? top250,
    int? seasonCount,
    int? episodeCount,
    int? displaySeason,
    int? displayEpisode,
    int? playcount,
    DateTime? lastPlayed,
    DateTime? dateAdded,
    String? trailer,
    String? code,
    DateTime? aired,
    String? kodiId,
    String? episodeGuideUrl,
    String? episodeGuideCache,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TvShowImpl;

  factory TvShow.fromJson(Map<String, dynamic> jsonSerialization) {
    return TvShow(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      sortTitle: jsonSerialization['sortTitle'] as String?,
      originalTitle: jsonSerialization['originalTitle'] as String?,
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
      premiered: jsonSerialization['premiered'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['premiered']),
      year: jsonSerialization['year'] as int?,
      status: jsonSerialization['status'] as String?,
      runtime: jsonSerialization['runtime'] as int?,
      userrating: (jsonSerialization['userrating'] as num?)?.toDouble(),
      top250: jsonSerialization['top250'] as int?,
      seasonCount: jsonSerialization['seasonCount'] as int?,
      episodeCount: jsonSerialization['episodeCount'] as int?,
      displaySeason: jsonSerialization['displaySeason'] as int?,
      displayEpisode: jsonSerialization['displayEpisode'] as int?,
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
      episodeGuideUrl: jsonSerialization['episodeGuideUrl'] as String?,
      episodeGuideCache: jsonSerialization['episodeGuideCache'] as String?,
      nfoPath: jsonSerialization['nfoPath'] as String?,
      directoryPath: jsonSerialization['directoryPath'] as String?,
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

  String? showTitle;

  String? plot;

  String? outline;

  String? tagline;

  String? mpaa;

  String? certification;

  String? studio;

  List<String>? genres;

  List<String>? tags;

  DateTime? premiered;

  int? year;

  String? status;

  int? runtime;

  double? userrating;

  int? top250;

  int? seasonCount;

  int? episodeCount;

  int? displaySeason;

  int? displayEpisode;

  int? playcount;

  DateTime? lastPlayed;

  DateTime? dateAdded;

  String? trailer;

  String? code;

  DateTime? aired;

  String? kodiId;

  String? episodeGuideUrl;

  String? episodeGuideCache;

  String? nfoPath;

  String? directoryPath;

  DateTime createdAt;

  DateTime updatedAt;

  TvShow copyWith({
    int? id,
    String? title,
    String? sortTitle,
    String? originalTitle,
    String? showTitle,
    String? plot,
    String? outline,
    String? tagline,
    String? mpaa,
    String? certification,
    String? studio,
    List<String>? genres,
    List<String>? tags,
    DateTime? premiered,
    int? year,
    String? status,
    int? runtime,
    double? userrating,
    int? top250,
    int? seasonCount,
    int? episodeCount,
    int? displaySeason,
    int? displayEpisode,
    int? playcount,
    DateTime? lastPlayed,
    DateTime? dateAdded,
    String? trailer,
    String? code,
    DateTime? aired,
    String? kodiId,
    String? episodeGuideUrl,
    String? episodeGuideCache,
    String? nfoPath,
    String? directoryPath,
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
      if (showTitle != null) 'showTitle': showTitle,
      if (plot != null) 'plot': plot,
      if (outline != null) 'outline': outline,
      if (tagline != null) 'tagline': tagline,
      if (mpaa != null) 'mpaa': mpaa,
      if (certification != null) 'certification': certification,
      if (studio != null) 'studio': studio,
      if (genres != null) 'genres': genres?.toJson(),
      if (tags != null) 'tags': tags?.toJson(),
      if (premiered != null) 'premiered': premiered?.toJson(),
      if (year != null) 'year': year,
      if (status != null) 'status': status,
      if (runtime != null) 'runtime': runtime,
      if (userrating != null) 'userrating': userrating,
      if (top250 != null) 'top250': top250,
      if (seasonCount != null) 'seasonCount': seasonCount,
      if (episodeCount != null) 'episodeCount': episodeCount,
      if (displaySeason != null) 'displaySeason': displaySeason,
      if (displayEpisode != null) 'displayEpisode': displayEpisode,
      if (playcount != null) 'playcount': playcount,
      if (lastPlayed != null) 'lastPlayed': lastPlayed?.toJson(),
      if (dateAdded != null) 'dateAdded': dateAdded?.toJson(),
      if (trailer != null) 'trailer': trailer,
      if (code != null) 'code': code,
      if (aired != null) 'aired': aired?.toJson(),
      if (kodiId != null) 'kodiId': kodiId,
      if (episodeGuideUrl != null) 'episodeGuideUrl': episodeGuideUrl,
      if (episodeGuideCache != null) 'episodeGuideCache': episodeGuideCache,
      if (nfoPath != null) 'nfoPath': nfoPath,
      if (directoryPath != null) 'directoryPath': directoryPath,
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

class _TvShowImpl extends TvShow {
  _TvShowImpl({
    int? id,
    required String title,
    String? sortTitle,
    String? originalTitle,
    String? showTitle,
    String? plot,
    String? outline,
    String? tagline,
    String? mpaa,
    String? certification,
    String? studio,
    List<String>? genres,
    List<String>? tags,
    DateTime? premiered,
    int? year,
    String? status,
    int? runtime,
    double? userrating,
    int? top250,
    int? seasonCount,
    int? episodeCount,
    int? displaySeason,
    int? displayEpisode,
    int? playcount,
    DateTime? lastPlayed,
    DateTime? dateAdded,
    String? trailer,
    String? code,
    DateTime? aired,
    String? kodiId,
    String? episodeGuideUrl,
    String? episodeGuideCache,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          title: title,
          sortTitle: sortTitle,
          originalTitle: originalTitle,
          showTitle: showTitle,
          plot: plot,
          outline: outline,
          tagline: tagline,
          mpaa: mpaa,
          certification: certification,
          studio: studio,
          genres: genres,
          tags: tags,
          premiered: premiered,
          year: year,
          status: status,
          runtime: runtime,
          userrating: userrating,
          top250: top250,
          seasonCount: seasonCount,
          episodeCount: episodeCount,
          displaySeason: displaySeason,
          displayEpisode: displayEpisode,
          playcount: playcount,
          lastPlayed: lastPlayed,
          dateAdded: dateAdded,
          trailer: trailer,
          code: code,
          aired: aired,
          kodiId: kodiId,
          episodeGuideUrl: episodeGuideUrl,
          episodeGuideCache: episodeGuideCache,
          nfoPath: nfoPath,
          directoryPath: directoryPath,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  @override
  TvShow copyWith({
    Object? id = _Undefined,
    String? title,
    Object? sortTitle = _Undefined,
    Object? originalTitle = _Undefined,
    Object? showTitle = _Undefined,
    Object? plot = _Undefined,
    Object? outline = _Undefined,
    Object? tagline = _Undefined,
    Object? mpaa = _Undefined,
    Object? certification = _Undefined,
    Object? studio = _Undefined,
    Object? genres = _Undefined,
    Object? tags = _Undefined,
    Object? premiered = _Undefined,
    Object? year = _Undefined,
    Object? status = _Undefined,
    Object? runtime = _Undefined,
    Object? userrating = _Undefined,
    Object? top250 = _Undefined,
    Object? seasonCount = _Undefined,
    Object? episodeCount = _Undefined,
    Object? displaySeason = _Undefined,
    Object? displayEpisode = _Undefined,
    Object? playcount = _Undefined,
    Object? lastPlayed = _Undefined,
    Object? dateAdded = _Undefined,
    Object? trailer = _Undefined,
    Object? code = _Undefined,
    Object? aired = _Undefined,
    Object? kodiId = _Undefined,
    Object? episodeGuideUrl = _Undefined,
    Object? episodeGuideCache = _Undefined,
    Object? nfoPath = _Undefined,
    Object? directoryPath = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TvShow(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      sortTitle: sortTitle is String? ? sortTitle : this.sortTitle,
      originalTitle:
          originalTitle is String? ? originalTitle : this.originalTitle,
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
      premiered: premiered is DateTime? ? premiered : this.premiered,
      year: year is int? ? year : this.year,
      status: status is String? ? status : this.status,
      runtime: runtime is int? ? runtime : this.runtime,
      userrating: userrating is double? ? userrating : this.userrating,
      top250: top250 is int? ? top250 : this.top250,
      seasonCount: seasonCount is int? ? seasonCount : this.seasonCount,
      episodeCount: episodeCount is int? ? episodeCount : this.episodeCount,
      displaySeason: displaySeason is int? ? displaySeason : this.displaySeason,
      displayEpisode:
          displayEpisode is int? ? displayEpisode : this.displayEpisode,
      playcount: playcount is int? ? playcount : this.playcount,
      lastPlayed: lastPlayed is DateTime? ? lastPlayed : this.lastPlayed,
      dateAdded: dateAdded is DateTime? ? dateAdded : this.dateAdded,
      trailer: trailer is String? ? trailer : this.trailer,
      code: code is String? ? code : this.code,
      aired: aired is DateTime? ? aired : this.aired,
      kodiId: kodiId is String? ? kodiId : this.kodiId,
      episodeGuideUrl:
          episodeGuideUrl is String? ? episodeGuideUrl : this.episodeGuideUrl,
      episodeGuideCache: episodeGuideCache is String?
          ? episodeGuideCache
          : this.episodeGuideCache,
      nfoPath: nfoPath is String? ? nfoPath : this.nfoPath,
      directoryPath:
          directoryPath is String? ? directoryPath : this.directoryPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
