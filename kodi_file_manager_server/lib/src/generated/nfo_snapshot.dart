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
import 'protocol.dart' as _i2;

abstract class NfoSnapshot extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  NfoSnapshot._({
    int? id,
    required this.mediaKind,
    required this.mediaId,
    required this.filePath,
    required this.originalXml,
    this.lastExportedXml,
    required this.importedAt,
    this.exportedAt,
  }) : super(id);

  factory NfoSnapshot({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String filePath,
    required String originalXml,
    String? lastExportedXml,
    required DateTime importedAt,
    DateTime? exportedAt,
  }) = _NfoSnapshotImpl;

  factory NfoSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return NfoSnapshot(
      id: jsonSerialization['id'] as int?,
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      filePath: jsonSerialization['filePath'] as String,
      originalXml: jsonSerialization['originalXml'] as String,
      lastExportedXml: jsonSerialization['lastExportedXml'] as String?,
      importedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['importedAt']),
      exportedAt: jsonSerialization['exportedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['exportedAt']),
    );
  }

  static final t = NfoSnapshotTable();

  static const db = NfoSnapshotRepository._();

  _i2.MediaKind mediaKind;

  int mediaId;

  String filePath;

  String originalXml;

  String? lastExportedXml;

  DateTime importedAt;

  DateTime? exportedAt;

  @override
  _i1.Table get table => t;

  NfoSnapshot copyWith({
    int? id,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? filePath,
    String? originalXml,
    String? lastExportedXml,
    DateTime? importedAt,
    DateTime? exportedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'filePath': filePath,
      'originalXml': originalXml,
      if (lastExportedXml != null) 'lastExportedXml': lastExportedXml,
      'importedAt': importedAt.toJson(),
      if (exportedAt != null) 'exportedAt': exportedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'filePath': filePath,
      'originalXml': originalXml,
      if (lastExportedXml != null) 'lastExportedXml': lastExportedXml,
      'importedAt': importedAt.toJson(),
      if (exportedAt != null) 'exportedAt': exportedAt?.toJson(),
    };
  }

  static NfoSnapshotInclude include() {
    return NfoSnapshotInclude._();
  }

  static NfoSnapshotIncludeList includeList({
    _i1.WhereExpressionBuilder<NfoSnapshotTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<NfoSnapshotTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<NfoSnapshotTable>? orderByList,
    NfoSnapshotInclude? include,
  }) {
    return NfoSnapshotIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NfoSnapshot.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(NfoSnapshot.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NfoSnapshotImpl extends NfoSnapshot {
  _NfoSnapshotImpl({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String filePath,
    required String originalXml,
    String? lastExportedXml,
    required DateTime importedAt,
    DateTime? exportedAt,
  }) : super._(
          id: id,
          mediaKind: mediaKind,
          mediaId: mediaId,
          filePath: filePath,
          originalXml: originalXml,
          lastExportedXml: lastExportedXml,
          importedAt: importedAt,
          exportedAt: exportedAt,
        );

  @override
  NfoSnapshot copyWith({
    Object? id = _Undefined,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? filePath,
    String? originalXml,
    Object? lastExportedXml = _Undefined,
    DateTime? importedAt,
    Object? exportedAt = _Undefined,
  }) {
    return NfoSnapshot(
      id: id is int? ? id : this.id,
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      filePath: filePath ?? this.filePath,
      originalXml: originalXml ?? this.originalXml,
      lastExportedXml:
          lastExportedXml is String? ? lastExportedXml : this.lastExportedXml,
      importedAt: importedAt ?? this.importedAt,
      exportedAt: exportedAt is DateTime? ? exportedAt : this.exportedAt,
    );
  }
}

class NfoSnapshotTable extends _i1.Table {
  NfoSnapshotTable({super.tableRelation}) : super(tableName: 'nfo_snapshot') {
    mediaKind = _i1.ColumnEnum(
      'mediaKind',
      this,
      _i1.EnumSerialization.byIndex,
    );
    mediaId = _i1.ColumnInt(
      'mediaId',
      this,
    );
    filePath = _i1.ColumnString(
      'filePath',
      this,
    );
    originalXml = _i1.ColumnString(
      'originalXml',
      this,
    );
    lastExportedXml = _i1.ColumnString(
      'lastExportedXml',
      this,
    );
    importedAt = _i1.ColumnDateTime(
      'importedAt',
      this,
    );
    exportedAt = _i1.ColumnDateTime(
      'exportedAt',
      this,
    );
  }

  late final _i1.ColumnEnum<_i2.MediaKind> mediaKind;

  late final _i1.ColumnInt mediaId;

  late final _i1.ColumnString filePath;

  late final _i1.ColumnString originalXml;

  late final _i1.ColumnString lastExportedXml;

  late final _i1.ColumnDateTime importedAt;

  late final _i1.ColumnDateTime exportedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        mediaKind,
        mediaId,
        filePath,
        originalXml,
        lastExportedXml,
        importedAt,
        exportedAt,
      ];
}

class NfoSnapshotInclude extends _i1.IncludeObject {
  NfoSnapshotInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => NfoSnapshot.t;
}

class NfoSnapshotIncludeList extends _i1.IncludeList {
  NfoSnapshotIncludeList._({
    _i1.WhereExpressionBuilder<NfoSnapshotTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NfoSnapshot.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => NfoSnapshot.t;
}

class NfoSnapshotRepository {
  const NfoSnapshotRepository._();

  Future<List<NfoSnapshot>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<NfoSnapshotTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<NfoSnapshotTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<NfoSnapshotTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<NfoSnapshot>(
      where: where?.call(NfoSnapshot.t),
      orderBy: orderBy?.call(NfoSnapshot.t),
      orderByList: orderByList?.call(NfoSnapshot.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<NfoSnapshot?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<NfoSnapshotTable>? where,
    int? offset,
    _i1.OrderByBuilder<NfoSnapshotTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<NfoSnapshotTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<NfoSnapshot>(
      where: where?.call(NfoSnapshot.t),
      orderBy: orderBy?.call(NfoSnapshot.t),
      orderByList: orderByList?.call(NfoSnapshot.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<NfoSnapshot?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<NfoSnapshot>(
      id,
      transaction: transaction,
    );
  }

  Future<List<NfoSnapshot>> insert(
    _i1.Session session,
    List<NfoSnapshot> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<NfoSnapshot>(
      rows,
      transaction: transaction,
    );
  }

  Future<NfoSnapshot> insertRow(
    _i1.Session session,
    NfoSnapshot row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<NfoSnapshot>(
      row,
      transaction: transaction,
    );
  }

  Future<List<NfoSnapshot>> update(
    _i1.Session session,
    List<NfoSnapshot> rows, {
    _i1.ColumnSelections<NfoSnapshotTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<NfoSnapshot>(
      rows,
      columns: columns?.call(NfoSnapshot.t),
      transaction: transaction,
    );
  }

  Future<NfoSnapshot> updateRow(
    _i1.Session session,
    NfoSnapshot row, {
    _i1.ColumnSelections<NfoSnapshotTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<NfoSnapshot>(
      row,
      columns: columns?.call(NfoSnapshot.t),
      transaction: transaction,
    );
  }

  Future<List<NfoSnapshot>> delete(
    _i1.Session session,
    List<NfoSnapshot> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<NfoSnapshot>(
      rows,
      transaction: transaction,
    );
  }

  Future<NfoSnapshot> deleteRow(
    _i1.Session session,
    NfoSnapshot row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NfoSnapshot>(
      row,
      transaction: transaction,
    );
  }

  Future<List<NfoSnapshot>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<NfoSnapshotTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<NfoSnapshot>(
      where: where(NfoSnapshot.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<NfoSnapshotTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<NfoSnapshot>(
      where: where?.call(NfoSnapshot.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
