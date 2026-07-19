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

abstract class Credit extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  Credit._({
    int? id,
    required this.personId,
    required this.mediaKind,
    required this.mediaId,
    required this.role,
    this.character,
    required this.sortOrder,
    this.thumb,
  }) : super(id);

  factory Credit({
    int? id,
    required int personId,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required _i2.CreditRole role,
    String? character,
    required int sortOrder,
    String? thumb,
  }) = _CreditImpl;

  factory Credit.fromJson(Map<String, dynamic> jsonSerialization) {
    return Credit(
      id: jsonSerialization['id'] as int?,
      personId: jsonSerialization['personId'] as int,
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      role: _i2.CreditRole.fromJson((jsonSerialization['role'] as int)),
      character: jsonSerialization['character'] as String?,
      sortOrder: jsonSerialization['sortOrder'] as int,
      thumb: jsonSerialization['thumb'] as String?,
    );
  }

  static final t = CreditTable();

  static const db = CreditRepository._();

  int personId;

  _i2.MediaKind mediaKind;

  int mediaId;

  _i2.CreditRole role;

  String? character;

  int sortOrder;

  String? thumb;

  @override
  _i1.Table get table => t;

  Credit copyWith({
    int? id,
    int? personId,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    _i2.CreditRole? role,
    String? character,
    int? sortOrder,
    String? thumb,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'personId': personId,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'role': role.toJson(),
      if (character != null) 'character': character,
      'sortOrder': sortOrder,
      if (thumb != null) 'thumb': thumb,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'personId': personId,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'role': role.toJson(),
      if (character != null) 'character': character,
      'sortOrder': sortOrder,
      if (thumb != null) 'thumb': thumb,
    };
  }

  static CreditInclude include() {
    return CreditInclude._();
  }

  static CreditIncludeList includeList({
    _i1.WhereExpressionBuilder<CreditTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CreditTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CreditTable>? orderByList,
    CreditInclude? include,
  }) {
    return CreditIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Credit.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Credit.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CreditImpl extends Credit {
  _CreditImpl({
    int? id,
    required int personId,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required _i2.CreditRole role,
    String? character,
    required int sortOrder,
    String? thumb,
  }) : super._(
          id: id,
          personId: personId,
          mediaKind: mediaKind,
          mediaId: mediaId,
          role: role,
          character: character,
          sortOrder: sortOrder,
          thumb: thumb,
        );

  @override
  Credit copyWith({
    Object? id = _Undefined,
    int? personId,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    _i2.CreditRole? role,
    Object? character = _Undefined,
    int? sortOrder,
    Object? thumb = _Undefined,
  }) {
    return Credit(
      id: id is int? ? id : this.id,
      personId: personId ?? this.personId,
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      role: role ?? this.role,
      character: character is String? ? character : this.character,
      sortOrder: sortOrder ?? this.sortOrder,
      thumb: thumb is String? ? thumb : this.thumb,
    );
  }
}

class CreditTable extends _i1.Table {
  CreditTable({super.tableRelation}) : super(tableName: 'credit') {
    personId = _i1.ColumnInt(
      'personId',
      this,
    );
    mediaKind = _i1.ColumnEnum(
      'mediaKind',
      this,
      _i1.EnumSerialization.byIndex,
    );
    mediaId = _i1.ColumnInt(
      'mediaId',
      this,
    );
    role = _i1.ColumnEnum(
      'role',
      this,
      _i1.EnumSerialization.byIndex,
    );
    character = _i1.ColumnString(
      'character',
      this,
    );
    sortOrder = _i1.ColumnInt(
      'sortOrder',
      this,
    );
    thumb = _i1.ColumnString(
      'thumb',
      this,
    );
  }

  late final _i1.ColumnInt personId;

  late final _i1.ColumnEnum<_i2.MediaKind> mediaKind;

  late final _i1.ColumnInt mediaId;

  late final _i1.ColumnEnum<_i2.CreditRole> role;

  late final _i1.ColumnString character;

  late final _i1.ColumnInt sortOrder;

  late final _i1.ColumnString thumb;

  @override
  List<_i1.Column> get columns => [
        id,
        personId,
        mediaKind,
        mediaId,
        role,
        character,
        sortOrder,
        thumb,
      ];
}

class CreditInclude extends _i1.IncludeObject {
  CreditInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => Credit.t;
}

class CreditIncludeList extends _i1.IncludeList {
  CreditIncludeList._({
    _i1.WhereExpressionBuilder<CreditTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Credit.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Credit.t;
}

class CreditRepository {
  const CreditRepository._();

  Future<List<Credit>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CreditTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CreditTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CreditTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Credit>(
      where: where?.call(Credit.t),
      orderBy: orderBy?.call(Credit.t),
      orderByList: orderByList?.call(Credit.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Credit?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CreditTable>? where,
    int? offset,
    _i1.OrderByBuilder<CreditTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CreditTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Credit>(
      where: where?.call(Credit.t),
      orderBy: orderBy?.call(Credit.t),
      orderByList: orderByList?.call(Credit.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Credit?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Credit>(
      id,
      transaction: transaction,
    );
  }

  Future<List<Credit>> insert(
    _i1.Session session,
    List<Credit> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Credit>(
      rows,
      transaction: transaction,
    );
  }

  Future<Credit> insertRow(
    _i1.Session session,
    Credit row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Credit>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Credit>> update(
    _i1.Session session,
    List<Credit> rows, {
    _i1.ColumnSelections<CreditTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Credit>(
      rows,
      columns: columns?.call(Credit.t),
      transaction: transaction,
    );
  }

  Future<Credit> updateRow(
    _i1.Session session,
    Credit row, {
    _i1.ColumnSelections<CreditTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Credit>(
      row,
      columns: columns?.call(Credit.t),
      transaction: transaction,
    );
  }

  Future<List<Credit>> delete(
    _i1.Session session,
    List<Credit> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Credit>(
      rows,
      transaction: transaction,
    );
  }

  Future<Credit> deleteRow(
    _i1.Session session,
    Credit row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Credit>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Credit>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<CreditTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Credit>(
      where: where(Credit.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CreditTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Credit>(
      where: where?.call(Credit.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
