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

abstract class LibraryRoot extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  LibraryRoot._({
    int? id,
    required this.name,
    required this.path,
    this.label,
    bool? enabled,
    required this.createdAt,
  })  : enabled = enabled ?? true,
        super(id);

  factory LibraryRoot({
    int? id,
    required String name,
    required String path,
    String? label,
    bool? enabled,
    required DateTime createdAt,
  }) = _LibraryRootImpl;

  factory LibraryRoot.fromJson(Map<String, dynamic> jsonSerialization) {
    return LibraryRoot(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      path: jsonSerialization['path'] as String,
      label: jsonSerialization['label'] as String?,
      enabled: jsonSerialization['enabled'] as bool,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = LibraryRootTable();

  static const db = LibraryRootRepository._();

  String name;

  String path;

  String? label;

  bool enabled;

  DateTime createdAt;

  @override
  _i1.Table get table => t;

  LibraryRoot copyWith({
    int? id,
    String? name,
    String? path,
    String? label,
    bool? enabled,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'path': path,
      if (label != null) 'label': label,
      'enabled': enabled,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'path': path,
      if (label != null) 'label': label,
      'enabled': enabled,
      'createdAt': createdAt.toJson(),
    };
  }

  static LibraryRootInclude include() {
    return LibraryRootInclude._();
  }

  static LibraryRootIncludeList includeList({
    _i1.WhereExpressionBuilder<LibraryRootTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LibraryRootTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LibraryRootTable>? orderByList,
    LibraryRootInclude? include,
  }) {
    return LibraryRootIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LibraryRoot.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(LibraryRoot.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LibraryRootImpl extends LibraryRoot {
  _LibraryRootImpl({
    int? id,
    required String name,
    required String path,
    String? label,
    bool? enabled,
    required DateTime createdAt,
  }) : super._(
          id: id,
          name: name,
          path: path,
          label: label,
          enabled: enabled,
          createdAt: createdAt,
        );

  @override
  LibraryRoot copyWith({
    Object? id = _Undefined,
    String? name,
    String? path,
    Object? label = _Undefined,
    bool? enabled,
    DateTime? createdAt,
  }) {
    return LibraryRoot(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      path: path ?? this.path,
      label: label is String? ? label : this.label,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class LibraryRootTable extends _i1.Table {
  LibraryRootTable({super.tableRelation}) : super(tableName: 'library_root') {
    name = _i1.ColumnString(
      'name',
      this,
    );
    path = _i1.ColumnString(
      'path',
      this,
    );
    label = _i1.ColumnString(
      'label',
      this,
    );
    enabled = _i1.ColumnBool(
      'enabled',
      this,
      hasDefault: true,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final _i1.ColumnString name;

  late final _i1.ColumnString path;

  late final _i1.ColumnString label;

  late final _i1.ColumnBool enabled;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
        id,
        name,
        path,
        label,
        enabled,
        createdAt,
      ];
}

class LibraryRootInclude extends _i1.IncludeObject {
  LibraryRootInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => LibraryRoot.t;
}

class LibraryRootIncludeList extends _i1.IncludeList {
  LibraryRootIncludeList._({
    _i1.WhereExpressionBuilder<LibraryRootTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LibraryRoot.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => LibraryRoot.t;
}

class LibraryRootRepository {
  const LibraryRootRepository._();

  Future<List<LibraryRoot>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<LibraryRootTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LibraryRootTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LibraryRootTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<LibraryRoot>(
      where: where?.call(LibraryRoot.t),
      orderBy: orderBy?.call(LibraryRoot.t),
      orderByList: orderByList?.call(LibraryRoot.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<LibraryRoot?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<LibraryRootTable>? where,
    int? offset,
    _i1.OrderByBuilder<LibraryRootTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LibraryRootTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<LibraryRoot>(
      where: where?.call(LibraryRoot.t),
      orderBy: orderBy?.call(LibraryRoot.t),
      orderByList: orderByList?.call(LibraryRoot.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<LibraryRoot?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<LibraryRoot>(
      id,
      transaction: transaction,
    );
  }

  Future<List<LibraryRoot>> insert(
    _i1.Session session,
    List<LibraryRoot> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<LibraryRoot>(
      rows,
      transaction: transaction,
    );
  }

  Future<LibraryRoot> insertRow(
    _i1.Session session,
    LibraryRoot row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<LibraryRoot>(
      row,
      transaction: transaction,
    );
  }

  Future<List<LibraryRoot>> update(
    _i1.Session session,
    List<LibraryRoot> rows, {
    _i1.ColumnSelections<LibraryRootTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<LibraryRoot>(
      rows,
      columns: columns?.call(LibraryRoot.t),
      transaction: transaction,
    );
  }

  Future<LibraryRoot> updateRow(
    _i1.Session session,
    LibraryRoot row, {
    _i1.ColumnSelections<LibraryRootTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<LibraryRoot>(
      row,
      columns: columns?.call(LibraryRoot.t),
      transaction: transaction,
    );
  }

  Future<List<LibraryRoot>> delete(
    _i1.Session session,
    List<LibraryRoot> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<LibraryRoot>(
      rows,
      transaction: transaction,
    );
  }

  Future<LibraryRoot> deleteRow(
    _i1.Session session,
    LibraryRoot row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LibraryRoot>(
      row,
      transaction: transaction,
    );
  }

  Future<List<LibraryRoot>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<LibraryRootTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<LibraryRoot>(
      where: where(LibraryRoot.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<LibraryRootTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<LibraryRoot>(
      where: where?.call(LibraryRoot.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
