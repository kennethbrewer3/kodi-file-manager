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

abstract class SubtitleTrack extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  SubtitleTrack._({
    int? id,
    this.episodeId,
    this.movieId,
    this.language,
    required this.filePath,
    this.encoding,
    required this.importedAt,
    required this.updatedAt,
  }) : super(id);

  factory SubtitleTrack({
    int? id,
    int? episodeId,
    int? movieId,
    String? language,
    required String filePath,
    String? encoding,
    required DateTime importedAt,
    required DateTime updatedAt,
  }) = _SubtitleTrackImpl;

  factory SubtitleTrack.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubtitleTrack(
      id: jsonSerialization['id'] as int?,
      episodeId: jsonSerialization['episodeId'] as int?,
      movieId: jsonSerialization['movieId'] as int?,
      language: jsonSerialization['language'] as String?,
      filePath: jsonSerialization['filePath'] as String,
      encoding: jsonSerialization['encoding'] as String?,
      importedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['importedAt']),
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = SubtitleTrackTable();

  static const db = SubtitleTrackRepository._();

  int? episodeId;

  int? movieId;

  String? language;

  String filePath;

  String? encoding;

  DateTime importedAt;

  DateTime updatedAt;

  @override
  _i1.Table get table => t;

  SubtitleTrack copyWith({
    int? id,
    int? episodeId,
    int? movieId,
    String? language,
    String? filePath,
    String? encoding,
    DateTime? importedAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (episodeId != null) 'episodeId': episodeId,
      if (movieId != null) 'movieId': movieId,
      if (language != null) 'language': language,
      'filePath': filePath,
      if (encoding != null) 'encoding': encoding,
      'importedAt': importedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      if (episodeId != null) 'episodeId': episodeId,
      if (movieId != null) 'movieId': movieId,
      if (language != null) 'language': language,
      'filePath': filePath,
      if (encoding != null) 'encoding': encoding,
      'importedAt': importedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static SubtitleTrackInclude include() {
    return SubtitleTrackInclude._();
  }

  static SubtitleTrackIncludeList includeList({
    _i1.WhereExpressionBuilder<SubtitleTrackTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SubtitleTrackTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SubtitleTrackTable>? orderByList,
    SubtitleTrackInclude? include,
  }) {
    return SubtitleTrackIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SubtitleTrack.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SubtitleTrack.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubtitleTrackImpl extends SubtitleTrack {
  _SubtitleTrackImpl({
    int? id,
    int? episodeId,
    int? movieId,
    String? language,
    required String filePath,
    String? encoding,
    required DateTime importedAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          episodeId: episodeId,
          movieId: movieId,
          language: language,
          filePath: filePath,
          encoding: encoding,
          importedAt: importedAt,
          updatedAt: updatedAt,
        );

  @override
  SubtitleTrack copyWith({
    Object? id = _Undefined,
    Object? episodeId = _Undefined,
    Object? movieId = _Undefined,
    Object? language = _Undefined,
    String? filePath,
    Object? encoding = _Undefined,
    DateTime? importedAt,
    DateTime? updatedAt,
  }) {
    return SubtitleTrack(
      id: id is int? ? id : this.id,
      episodeId: episodeId is int? ? episodeId : this.episodeId,
      movieId: movieId is int? ? movieId : this.movieId,
      language: language is String? ? language : this.language,
      filePath: filePath ?? this.filePath,
      encoding: encoding is String? ? encoding : this.encoding,
      importedAt: importedAt ?? this.importedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class SubtitleTrackTable extends _i1.Table {
  SubtitleTrackTable({super.tableRelation})
      : super(tableName: 'subtitle_track') {
    episodeId = _i1.ColumnInt(
      'episodeId',
      this,
    );
    movieId = _i1.ColumnInt(
      'movieId',
      this,
    );
    language = _i1.ColumnString(
      'language',
      this,
    );
    filePath = _i1.ColumnString(
      'filePath',
      this,
    );
    encoding = _i1.ColumnString(
      'encoding',
      this,
    );
    importedAt = _i1.ColumnDateTime(
      'importedAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final _i1.ColumnInt episodeId;

  late final _i1.ColumnInt movieId;

  late final _i1.ColumnString language;

  late final _i1.ColumnString filePath;

  late final _i1.ColumnString encoding;

  late final _i1.ColumnDateTime importedAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        episodeId,
        movieId,
        language,
        filePath,
        encoding,
        importedAt,
        updatedAt,
      ];
}

class SubtitleTrackInclude extends _i1.IncludeObject {
  SubtitleTrackInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => SubtitleTrack.t;
}

class SubtitleTrackIncludeList extends _i1.IncludeList {
  SubtitleTrackIncludeList._({
    _i1.WhereExpressionBuilder<SubtitleTrackTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SubtitleTrack.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => SubtitleTrack.t;
}

class SubtitleTrackRepository {
  const SubtitleTrackRepository._();

  Future<List<SubtitleTrack>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SubtitleTrackTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SubtitleTrackTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SubtitleTrackTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<SubtitleTrack>(
      where: where?.call(SubtitleTrack.t),
      orderBy: orderBy?.call(SubtitleTrack.t),
      orderByList: orderByList?.call(SubtitleTrack.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<SubtitleTrack?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SubtitleTrackTable>? where,
    int? offset,
    _i1.OrderByBuilder<SubtitleTrackTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SubtitleTrackTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<SubtitleTrack>(
      where: where?.call(SubtitleTrack.t),
      orderBy: orderBy?.call(SubtitleTrack.t),
      orderByList: orderByList?.call(SubtitleTrack.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<SubtitleTrack?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<SubtitleTrack>(
      id,
      transaction: transaction,
    );
  }

  Future<List<SubtitleTrack>> insert(
    _i1.Session session,
    List<SubtitleTrack> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<SubtitleTrack>(
      rows,
      transaction: transaction,
    );
  }

  Future<SubtitleTrack> insertRow(
    _i1.Session session,
    SubtitleTrack row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SubtitleTrack>(
      row,
      transaction: transaction,
    );
  }

  Future<List<SubtitleTrack>> update(
    _i1.Session session,
    List<SubtitleTrack> rows, {
    _i1.ColumnSelections<SubtitleTrackTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SubtitleTrack>(
      rows,
      columns: columns?.call(SubtitleTrack.t),
      transaction: transaction,
    );
  }

  Future<SubtitleTrack> updateRow(
    _i1.Session session,
    SubtitleTrack row, {
    _i1.ColumnSelections<SubtitleTrackTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SubtitleTrack>(
      row,
      columns: columns?.call(SubtitleTrack.t),
      transaction: transaction,
    );
  }

  Future<List<SubtitleTrack>> delete(
    _i1.Session session,
    List<SubtitleTrack> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SubtitleTrack>(
      rows,
      transaction: transaction,
    );
  }

  Future<SubtitleTrack> deleteRow(
    _i1.Session session,
    SubtitleTrack row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SubtitleTrack>(
      row,
      transaction: transaction,
    );
  }

  Future<List<SubtitleTrack>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SubtitleTrackTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SubtitleTrack>(
      where: where(SubtitleTrack.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SubtitleTrackTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SubtitleTrack>(
      where: where?.call(SubtitleTrack.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
