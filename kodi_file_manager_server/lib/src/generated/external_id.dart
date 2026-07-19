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

abstract class ExternalId extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  ExternalId._({
    int? id,
    required this.mediaKind,
    required this.mediaId,
    required this.type,
    required this.value,
    bool? isDefault,
  })  : isDefault = isDefault ?? false,
        super(id);

  factory ExternalId({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String type,
    required String value,
    bool? isDefault,
  }) = _ExternalIdImpl;

  factory ExternalId.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExternalId(
      id: jsonSerialization['id'] as int?,
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      type: jsonSerialization['type'] as String,
      value: jsonSerialization['value'] as String,
      isDefault: jsonSerialization['isDefault'] as bool,
    );
  }

  static final t = ExternalIdTable();

  static const db = ExternalIdRepository._();

  _i2.MediaKind mediaKind;

  int mediaId;

  String type;

  String value;

  bool isDefault;

  @override
  _i1.Table get table => t;

  ExternalId copyWith({
    int? id,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? type,
    String? value,
    bool? isDefault,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'type': type,
      'value': value,
      'isDefault': isDefault,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'type': type,
      'value': value,
      'isDefault': isDefault,
    };
  }

  static ExternalIdInclude include() {
    return ExternalIdInclude._();
  }

  static ExternalIdIncludeList includeList({
    _i1.WhereExpressionBuilder<ExternalIdTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ExternalIdTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ExternalIdTable>? orderByList,
    ExternalIdInclude? include,
  }) {
    return ExternalIdIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExternalId.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ExternalId.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExternalIdImpl extends ExternalId {
  _ExternalIdImpl({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String type,
    required String value,
    bool? isDefault,
  }) : super._(
          id: id,
          mediaKind: mediaKind,
          mediaId: mediaId,
          type: type,
          value: value,
          isDefault: isDefault,
        );

  @override
  ExternalId copyWith({
    Object? id = _Undefined,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? type,
    String? value,
    bool? isDefault,
  }) {
    return ExternalId(
      id: id is int? ? id : this.id,
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      type: type ?? this.type,
      value: value ?? this.value,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}

class ExternalIdTable extends _i1.Table {
  ExternalIdTable({super.tableRelation}) : super(tableName: 'external_id') {
    mediaKind = _i1.ColumnEnum(
      'mediaKind',
      this,
      _i1.EnumSerialization.byIndex,
    );
    mediaId = _i1.ColumnInt(
      'mediaId',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    value = _i1.ColumnString(
      'value',
      this,
    );
    isDefault = _i1.ColumnBool(
      'isDefault',
      this,
      hasDefault: true,
    );
  }

  late final _i1.ColumnEnum<_i2.MediaKind> mediaKind;

  late final _i1.ColumnInt mediaId;

  late final _i1.ColumnString type;

  late final _i1.ColumnString value;

  late final _i1.ColumnBool isDefault;

  @override
  List<_i1.Column> get columns => [
        id,
        mediaKind,
        mediaId,
        type,
        value,
        isDefault,
      ];
}

class ExternalIdInclude extends _i1.IncludeObject {
  ExternalIdInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => ExternalId.t;
}

class ExternalIdIncludeList extends _i1.IncludeList {
  ExternalIdIncludeList._({
    _i1.WhereExpressionBuilder<ExternalIdTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExternalId.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => ExternalId.t;
}

class ExternalIdRepository {
  const ExternalIdRepository._();

  Future<List<ExternalId>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ExternalIdTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ExternalIdTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ExternalIdTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<ExternalId>(
      where: where?.call(ExternalId.t),
      orderBy: orderBy?.call(ExternalId.t),
      orderByList: orderByList?.call(ExternalId.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<ExternalId?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ExternalIdTable>? where,
    int? offset,
    _i1.OrderByBuilder<ExternalIdTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ExternalIdTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<ExternalId>(
      where: where?.call(ExternalId.t),
      orderBy: orderBy?.call(ExternalId.t),
      orderByList: orderByList?.call(ExternalId.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<ExternalId?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<ExternalId>(
      id,
      transaction: transaction,
    );
  }

  Future<List<ExternalId>> insert(
    _i1.Session session,
    List<ExternalId> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ExternalId>(
      rows,
      transaction: transaction,
    );
  }

  Future<ExternalId> insertRow(
    _i1.Session session,
    ExternalId row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExternalId>(
      row,
      transaction: transaction,
    );
  }

  Future<List<ExternalId>> update(
    _i1.Session session,
    List<ExternalId> rows, {
    _i1.ColumnSelections<ExternalIdTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ExternalId>(
      rows,
      columns: columns?.call(ExternalId.t),
      transaction: transaction,
    );
  }

  Future<ExternalId> updateRow(
    _i1.Session session,
    ExternalId row, {
    _i1.ColumnSelections<ExternalIdTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExternalId>(
      row,
      columns: columns?.call(ExternalId.t),
      transaction: transaction,
    );
  }

  Future<List<ExternalId>> delete(
    _i1.Session session,
    List<ExternalId> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ExternalId>(
      rows,
      transaction: transaction,
    );
  }

  Future<ExternalId> deleteRow(
    _i1.Session session,
    ExternalId row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExternalId>(
      row,
      transaction: transaction,
    );
  }

  Future<List<ExternalId>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ExternalIdTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ExternalId>(
      where: where(ExternalId.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ExternalIdTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ExternalId>(
      where: where?.call(ExternalId.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
