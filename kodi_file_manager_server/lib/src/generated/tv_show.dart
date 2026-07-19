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

abstract class TvShow extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  TvShow._({
    int? id,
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
  }) : super(id);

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

  static final t = TvShowTable();

  static const db = TvShowRepository._();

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

  @override
  _i1.Table get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static TvShowInclude include() {
    return TvShowInclude._();
  }

  static TvShowIncludeList includeList({
    _i1.WhereExpressionBuilder<TvShowTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TvShowTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TvShowTable>? orderByList,
    TvShowInclude? include,
  }) {
    return TvShowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TvShow.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(TvShow.t),
      include: include,
    );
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

class TvShowTable extends _i1.Table {
  TvShowTable({super.tableRelation}) : super(tableName: 'tv_show') {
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
    seasonCount = _i1.ColumnInt(
      'seasonCount',
      this,
    );
    episodeCount = _i1.ColumnInt(
      'episodeCount',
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
    episodeGuideUrl = _i1.ColumnString(
      'episodeGuideUrl',
      this,
    );
    episodeGuideCache = _i1.ColumnString(
      'episodeGuideCache',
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

  late final _i1.ColumnString showTitle;

  late final _i1.ColumnString plot;

  late final _i1.ColumnString outline;

  late final _i1.ColumnString tagline;

  late final _i1.ColumnString mpaa;

  late final _i1.ColumnString certification;

  late final _i1.ColumnString studio;

  late final _i1.ColumnSerializable genres;

  late final _i1.ColumnSerializable tags;

  late final _i1.ColumnDateTime premiered;

  late final _i1.ColumnInt year;

  late final _i1.ColumnString status;

  late final _i1.ColumnInt runtime;

  late final _i1.ColumnDouble userrating;

  late final _i1.ColumnInt top250;

  late final _i1.ColumnInt seasonCount;

  late final _i1.ColumnInt episodeCount;

  late final _i1.ColumnInt displaySeason;

  late final _i1.ColumnInt displayEpisode;

  late final _i1.ColumnInt playcount;

  late final _i1.ColumnDateTime lastPlayed;

  late final _i1.ColumnDateTime dateAdded;

  late final _i1.ColumnString trailer;

  late final _i1.ColumnString code;

  late final _i1.ColumnDateTime aired;

  late final _i1.ColumnString kodiId;

  late final _i1.ColumnString episodeGuideUrl;

  late final _i1.ColumnString episodeGuideCache;

  late final _i1.ColumnString nfoPath;

  late final _i1.ColumnString directoryPath;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        title,
        sortTitle,
        originalTitle,
        showTitle,
        plot,
        outline,
        tagline,
        mpaa,
        certification,
        studio,
        genres,
        tags,
        premiered,
        year,
        status,
        runtime,
        userrating,
        top250,
        seasonCount,
        episodeCount,
        displaySeason,
        displayEpisode,
        playcount,
        lastPlayed,
        dateAdded,
        trailer,
        code,
        aired,
        kodiId,
        episodeGuideUrl,
        episodeGuideCache,
        nfoPath,
        directoryPath,
        createdAt,
        updatedAt,
      ];
}

class TvShowInclude extends _i1.IncludeObject {
  TvShowInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => TvShow.t;
}

class TvShowIncludeList extends _i1.IncludeList {
  TvShowIncludeList._({
    _i1.WhereExpressionBuilder<TvShowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TvShow.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => TvShow.t;
}

class TvShowRepository {
  const TvShowRepository._();

  Future<List<TvShow>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<TvShowTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TvShowTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TvShowTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<TvShow>(
      where: where?.call(TvShow.t),
      orderBy: orderBy?.call(TvShow.t),
      orderByList: orderByList?.call(TvShow.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<TvShow?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<TvShowTable>? where,
    int? offset,
    _i1.OrderByBuilder<TvShowTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TvShowTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<TvShow>(
      where: where?.call(TvShow.t),
      orderBy: orderBy?.call(TvShow.t),
      orderByList: orderByList?.call(TvShow.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<TvShow?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<TvShow>(
      id,
      transaction: transaction,
    );
  }

  Future<List<TvShow>> insert(
    _i1.Session session,
    List<TvShow> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<TvShow>(
      rows,
      transaction: transaction,
    );
  }

  Future<TvShow> insertRow(
    _i1.Session session,
    TvShow row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<TvShow>(
      row,
      transaction: transaction,
    );
  }

  Future<List<TvShow>> update(
    _i1.Session session,
    List<TvShow> rows, {
    _i1.ColumnSelections<TvShowTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<TvShow>(
      rows,
      columns: columns?.call(TvShow.t),
      transaction: transaction,
    );
  }

  Future<TvShow> updateRow(
    _i1.Session session,
    TvShow row, {
    _i1.ColumnSelections<TvShowTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<TvShow>(
      row,
      columns: columns?.call(TvShow.t),
      transaction: transaction,
    );
  }

  Future<List<TvShow>> delete(
    _i1.Session session,
    List<TvShow> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<TvShow>(
      rows,
      transaction: transaction,
    );
  }

  Future<TvShow> deleteRow(
    _i1.Session session,
    TvShow row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TvShow>(
      row,
      transaction: transaction,
    );
  }

  Future<List<TvShow>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<TvShowTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<TvShow>(
      where: where(TvShow.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<TvShowTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<TvShow>(
      where: where?.call(TvShow.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
