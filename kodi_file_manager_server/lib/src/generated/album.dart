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

abstract class Album extends _i1.TableRow implements _i1.ProtocolSerialization {
  Album._({
    int? id,
    required this.title,
    this.genres,
    this.styles,
    this.moods,
    this.themes,
    bool? compilation,
    bool? boxset,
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
    this.nfoPath,
    this.directoryPath,
    required this.createdAt,
    required this.updatedAt,
  })  : compilation = compilation ?? false,
        boxset = boxset ?? false,
        super(id);

  factory Album({
    int? id,
    required String title,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? themes,
    bool? compilation,
    bool? boxset,
    String? review,
    String? albumType,
    DateTime? releaseDate,
    String? label,
    double? rating,
    double? ratingMax,
    double? userrating,
    double? userratingMax,
    int? votes,
    int? year,
    String? musicBrainzAlbumId,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AlbumImpl;

  factory Album.fromJson(Map<String, dynamic> jsonSerialization) {
    return Album(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      genres: (jsonSerialization['genres'] as List?)
          ?.map((e) => e as String)
          .toList(),
      styles: (jsonSerialization['styles'] as List?)
          ?.map((e) => e as String)
          .toList(),
      moods: (jsonSerialization['moods'] as List?)
          ?.map((e) => e as String)
          .toList(),
      themes: (jsonSerialization['themes'] as List?)
          ?.map((e) => e as String)
          .toList(),
      compilation: jsonSerialization['compilation'] as bool,
      boxset: jsonSerialization['boxset'] as bool,
      review: jsonSerialization['review'] as String?,
      albumType: jsonSerialization['albumType'] as String?,
      releaseDate: jsonSerialization['releaseDate'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['releaseDate']),
      label: jsonSerialization['label'] as String?,
      rating: (jsonSerialization['rating'] as num?)?.toDouble(),
      ratingMax: (jsonSerialization['ratingMax'] as num?)?.toDouble(),
      userrating: (jsonSerialization['userrating'] as num?)?.toDouble(),
      userratingMax: (jsonSerialization['userratingMax'] as num?)?.toDouble(),
      votes: jsonSerialization['votes'] as int?,
      year: jsonSerialization['year'] as int?,
      musicBrainzAlbumId: jsonSerialization['musicBrainzAlbumId'] as String?,
      nfoPath: jsonSerialization['nfoPath'] as String?,
      directoryPath: jsonSerialization['directoryPath'] as String?,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = AlbumTable();

  static const db = AlbumRepository._();

  String title;

  List<String>? genres;

  List<String>? styles;

  List<String>? moods;

  List<String>? themes;

  bool compilation;

  bool boxset;

  String? review;

  String? albumType;

  DateTime? releaseDate;

  String? label;

  double? rating;

  double? ratingMax;

  double? userrating;

  double? userratingMax;

  int? votes;

  int? year;

  String? musicBrainzAlbumId;

  String? nfoPath;

  String? directoryPath;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table get table => t;

  Album copyWith({
    int? id,
    String? title,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? themes,
    bool? compilation,
    bool? boxset,
    String? review,
    String? albumType,
    DateTime? releaseDate,
    String? label,
    double? rating,
    double? ratingMax,
    double? userrating,
    double? userratingMax,
    int? votes,
    int? year,
    String? musicBrainzAlbumId,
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
      if (genres != null) 'genres': genres?.toJson(),
      if (styles != null) 'styles': styles?.toJson(),
      if (moods != null) 'moods': moods?.toJson(),
      if (themes != null) 'themes': themes?.toJson(),
      'compilation': compilation,
      'boxset': boxset,
      if (review != null) 'review': review,
      if (albumType != null) 'albumType': albumType,
      if (releaseDate != null) 'releaseDate': releaseDate?.toJson(),
      if (label != null) 'label': label,
      if (rating != null) 'rating': rating,
      if (ratingMax != null) 'ratingMax': ratingMax,
      if (userrating != null) 'userrating': userrating,
      if (userratingMax != null) 'userratingMax': userratingMax,
      if (votes != null) 'votes': votes,
      if (year != null) 'year': year,
      if (musicBrainzAlbumId != null) 'musicBrainzAlbumId': musicBrainzAlbumId,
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
      if (genres != null) 'genres': genres?.toJson(),
      if (styles != null) 'styles': styles?.toJson(),
      if (moods != null) 'moods': moods?.toJson(),
      if (themes != null) 'themes': themes?.toJson(),
      'compilation': compilation,
      'boxset': boxset,
      if (review != null) 'review': review,
      if (albumType != null) 'albumType': albumType,
      if (releaseDate != null) 'releaseDate': releaseDate?.toJson(),
      if (label != null) 'label': label,
      if (rating != null) 'rating': rating,
      if (ratingMax != null) 'ratingMax': ratingMax,
      if (userrating != null) 'userrating': userrating,
      if (userratingMax != null) 'userratingMax': userratingMax,
      if (votes != null) 'votes': votes,
      if (year != null) 'year': year,
      if (musicBrainzAlbumId != null) 'musicBrainzAlbumId': musicBrainzAlbumId,
      if (nfoPath != null) 'nfoPath': nfoPath,
      if (directoryPath != null) 'directoryPath': directoryPath,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static AlbumInclude include() {
    return AlbumInclude._();
  }

  static AlbumIncludeList includeList({
    _i1.WhereExpressionBuilder<AlbumTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AlbumTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AlbumTable>? orderByList,
    AlbumInclude? include,
  }) {
    return AlbumIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Album.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Album.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AlbumImpl extends Album {
  _AlbumImpl({
    int? id,
    required String title,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? themes,
    bool? compilation,
    bool? boxset,
    String? review,
    String? albumType,
    DateTime? releaseDate,
    String? label,
    double? rating,
    double? ratingMax,
    double? userrating,
    double? userratingMax,
    int? votes,
    int? year,
    String? musicBrainzAlbumId,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          title: title,
          genres: genres,
          styles: styles,
          moods: moods,
          themes: themes,
          compilation: compilation,
          boxset: boxset,
          review: review,
          albumType: albumType,
          releaseDate: releaseDate,
          label: label,
          rating: rating,
          ratingMax: ratingMax,
          userrating: userrating,
          userratingMax: userratingMax,
          votes: votes,
          year: year,
          musicBrainzAlbumId: musicBrainzAlbumId,
          nfoPath: nfoPath,
          directoryPath: directoryPath,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  @override
  Album copyWith({
    Object? id = _Undefined,
    String? title,
    Object? genres = _Undefined,
    Object? styles = _Undefined,
    Object? moods = _Undefined,
    Object? themes = _Undefined,
    bool? compilation,
    bool? boxset,
    Object? review = _Undefined,
    Object? albumType = _Undefined,
    Object? releaseDate = _Undefined,
    Object? label = _Undefined,
    Object? rating = _Undefined,
    Object? ratingMax = _Undefined,
    Object? userrating = _Undefined,
    Object? userratingMax = _Undefined,
    Object? votes = _Undefined,
    Object? year = _Undefined,
    Object? musicBrainzAlbumId = _Undefined,
    Object? nfoPath = _Undefined,
    Object? directoryPath = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Album(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      genres: genres is List<String>?
          ? genres
          : this.genres?.map((e0) => e0).toList(),
      styles: styles is List<String>?
          ? styles
          : this.styles?.map((e0) => e0).toList(),
      moods:
          moods is List<String>? ? moods : this.moods?.map((e0) => e0).toList(),
      themes: themes is List<String>?
          ? themes
          : this.themes?.map((e0) => e0).toList(),
      compilation: compilation ?? this.compilation,
      boxset: boxset ?? this.boxset,
      review: review is String? ? review : this.review,
      albumType: albumType is String? ? albumType : this.albumType,
      releaseDate: releaseDate is DateTime? ? releaseDate : this.releaseDate,
      label: label is String? ? label : this.label,
      rating: rating is double? ? rating : this.rating,
      ratingMax: ratingMax is double? ? ratingMax : this.ratingMax,
      userrating: userrating is double? ? userrating : this.userrating,
      userratingMax:
          userratingMax is double? ? userratingMax : this.userratingMax,
      votes: votes is int? ? votes : this.votes,
      year: year is int? ? year : this.year,
      musicBrainzAlbumId: musicBrainzAlbumId is String?
          ? musicBrainzAlbumId
          : this.musicBrainzAlbumId,
      nfoPath: nfoPath is String? ? nfoPath : this.nfoPath,
      directoryPath:
          directoryPath is String? ? directoryPath : this.directoryPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AlbumTable extends _i1.Table {
  AlbumTable({super.tableRelation}) : super(tableName: 'album') {
    title = _i1.ColumnString(
      'title',
      this,
    );
    genres = _i1.ColumnSerializable(
      'genres',
      this,
    );
    styles = _i1.ColumnSerializable(
      'styles',
      this,
    );
    moods = _i1.ColumnSerializable(
      'moods',
      this,
    );
    themes = _i1.ColumnSerializable(
      'themes',
      this,
    );
    compilation = _i1.ColumnBool(
      'compilation',
      this,
      hasDefault: true,
    );
    boxset = _i1.ColumnBool(
      'boxset',
      this,
      hasDefault: true,
    );
    review = _i1.ColumnString(
      'review',
      this,
    );
    albumType = _i1.ColumnString(
      'albumType',
      this,
    );
    releaseDate = _i1.ColumnDateTime(
      'releaseDate',
      this,
    );
    label = _i1.ColumnString(
      'label',
      this,
    );
    rating = _i1.ColumnDouble(
      'rating',
      this,
    );
    ratingMax = _i1.ColumnDouble(
      'ratingMax',
      this,
    );
    userrating = _i1.ColumnDouble(
      'userrating',
      this,
    );
    userratingMax = _i1.ColumnDouble(
      'userratingMax',
      this,
    );
    votes = _i1.ColumnInt(
      'votes',
      this,
    );
    year = _i1.ColumnInt(
      'year',
      this,
    );
    musicBrainzAlbumId = _i1.ColumnString(
      'musicBrainzAlbumId',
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

  late final _i1.ColumnSerializable genres;

  late final _i1.ColumnSerializable styles;

  late final _i1.ColumnSerializable moods;

  late final _i1.ColumnSerializable themes;

  late final _i1.ColumnBool compilation;

  late final _i1.ColumnBool boxset;

  late final _i1.ColumnString review;

  late final _i1.ColumnString albumType;

  late final _i1.ColumnDateTime releaseDate;

  late final _i1.ColumnString label;

  late final _i1.ColumnDouble rating;

  late final _i1.ColumnDouble ratingMax;

  late final _i1.ColumnDouble userrating;

  late final _i1.ColumnDouble userratingMax;

  late final _i1.ColumnInt votes;

  late final _i1.ColumnInt year;

  late final _i1.ColumnString musicBrainzAlbumId;

  late final _i1.ColumnString nfoPath;

  late final _i1.ColumnString directoryPath;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        title,
        genres,
        styles,
        moods,
        themes,
        compilation,
        boxset,
        review,
        albumType,
        releaseDate,
        label,
        rating,
        ratingMax,
        userrating,
        userratingMax,
        votes,
        year,
        musicBrainzAlbumId,
        nfoPath,
        directoryPath,
        createdAt,
        updatedAt,
      ];
}

class AlbumInclude extends _i1.IncludeObject {
  AlbumInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => Album.t;
}

class AlbumIncludeList extends _i1.IncludeList {
  AlbumIncludeList._({
    _i1.WhereExpressionBuilder<AlbumTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Album.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Album.t;
}

class AlbumRepository {
  const AlbumRepository._();

  Future<List<Album>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AlbumTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AlbumTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AlbumTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Album>(
      where: where?.call(Album.t),
      orderBy: orderBy?.call(Album.t),
      orderByList: orderByList?.call(Album.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Album?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AlbumTable>? where,
    int? offset,
    _i1.OrderByBuilder<AlbumTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AlbumTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Album>(
      where: where?.call(Album.t),
      orderBy: orderBy?.call(Album.t),
      orderByList: orderByList?.call(Album.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Album?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Album>(
      id,
      transaction: transaction,
    );
  }

  Future<List<Album>> insert(
    _i1.Session session,
    List<Album> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Album>(
      rows,
      transaction: transaction,
    );
  }

  Future<Album> insertRow(
    _i1.Session session,
    Album row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Album>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Album>> update(
    _i1.Session session,
    List<Album> rows, {
    _i1.ColumnSelections<AlbumTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Album>(
      rows,
      columns: columns?.call(Album.t),
      transaction: transaction,
    );
  }

  Future<Album> updateRow(
    _i1.Session session,
    Album row, {
    _i1.ColumnSelections<AlbumTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Album>(
      row,
      columns: columns?.call(Album.t),
      transaction: transaction,
    );
  }

  Future<List<Album>> delete(
    _i1.Session session,
    List<Album> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Album>(
      rows,
      transaction: transaction,
    );
  }

  Future<Album> deleteRow(
    _i1.Session session,
    Album row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Album>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Album>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<AlbumTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Album>(
      where: where(Album.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AlbumTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Album>(
      where: where?.call(Album.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
