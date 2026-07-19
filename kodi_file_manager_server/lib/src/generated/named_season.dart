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

abstract class NamedSeason extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  NamedSeason._({
    int? id,
    required this.tvShowId,
    required this.number,
    required this.name,
  }) : super(id);

  factory NamedSeason({
    int? id,
    required int tvShowId,
    required int number,
    required String name,
  }) = _NamedSeasonImpl;

  factory NamedSeason.fromJson(Map<String, dynamic> jsonSerialization) {
    return NamedSeason(
      id: jsonSerialization['id'] as int?,
      tvShowId: jsonSerialization['tvShowId'] as int,
      number: jsonSerialization['number'] as int,
      name: jsonSerialization['name'] as String,
    );
  }

  static final t = NamedSeasonTable();

  static const db = NamedSeasonRepository._();

  int tvShowId;

  int number;

  String name;

  @override
  _i1.Table get table => t;

  NamedSeason copyWith({
    int? id,
    int? tvShowId,
    int? number,
    String? name,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'tvShowId': tvShowId,
      'number': number,
      'name': name,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'tvShowId': tvShowId,
      'number': number,
      'name': name,
    };
  }

  static NamedSeasonInclude include() {
    return NamedSeasonInclude._();
  }

  static NamedSeasonIncludeList includeList({
    _i1.WhereExpressionBuilder<NamedSeasonTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<NamedSeasonTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<NamedSeasonTable>? orderByList,
    NamedSeasonInclude? include,
  }) {
    return NamedSeasonIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NamedSeason.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(NamedSeason.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NamedSeasonImpl extends NamedSeason {
  _NamedSeasonImpl({
    int? id,
    required int tvShowId,
    required int number,
    required String name,
  }) : super._(
          id: id,
          tvShowId: tvShowId,
          number: number,
          name: name,
        );

  @override
  NamedSeason copyWith({
    Object? id = _Undefined,
    int? tvShowId,
    int? number,
    String? name,
  }) {
    return NamedSeason(
      id: id is int? ? id : this.id,
      tvShowId: tvShowId ?? this.tvShowId,
      number: number ?? this.number,
      name: name ?? this.name,
    );
  }
}

class NamedSeasonTable extends _i1.Table {
  NamedSeasonTable({super.tableRelation}) : super(tableName: 'named_season') {
    tvShowId = _i1.ColumnInt(
      'tvShowId',
      this,
    );
    number = _i1.ColumnInt(
      'number',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
  }

  late final _i1.ColumnInt tvShowId;

  late final _i1.ColumnInt number;

  late final _i1.ColumnString name;

  @override
  List<_i1.Column> get columns => [
        id,
        tvShowId,
        number,
        name,
      ];
}

class NamedSeasonInclude extends _i1.IncludeObject {
  NamedSeasonInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => NamedSeason.t;
}

class NamedSeasonIncludeList extends _i1.IncludeList {
  NamedSeasonIncludeList._({
    _i1.WhereExpressionBuilder<NamedSeasonTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NamedSeason.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => NamedSeason.t;
}

class NamedSeasonRepository {
  const NamedSeasonRepository._();

  Future<List<NamedSeason>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<NamedSeasonTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<NamedSeasonTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<NamedSeasonTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<NamedSeason>(
      where: where?.call(NamedSeason.t),
      orderBy: orderBy?.call(NamedSeason.t),
      orderByList: orderByList?.call(NamedSeason.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<NamedSeason?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<NamedSeasonTable>? where,
    int? offset,
    _i1.OrderByBuilder<NamedSeasonTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<NamedSeasonTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<NamedSeason>(
      where: where?.call(NamedSeason.t),
      orderBy: orderBy?.call(NamedSeason.t),
      orderByList: orderByList?.call(NamedSeason.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<NamedSeason?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<NamedSeason>(
      id,
      transaction: transaction,
    );
  }

  Future<List<NamedSeason>> insert(
    _i1.Session session,
    List<NamedSeason> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<NamedSeason>(
      rows,
      transaction: transaction,
    );
  }

  Future<NamedSeason> insertRow(
    _i1.Session session,
    NamedSeason row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<NamedSeason>(
      row,
      transaction: transaction,
    );
  }

  Future<List<NamedSeason>> update(
    _i1.Session session,
    List<NamedSeason> rows, {
    _i1.ColumnSelections<NamedSeasonTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<NamedSeason>(
      rows,
      columns: columns?.call(NamedSeason.t),
      transaction: transaction,
    );
  }

  Future<NamedSeason> updateRow(
    _i1.Session session,
    NamedSeason row, {
    _i1.ColumnSelections<NamedSeasonTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<NamedSeason>(
      row,
      columns: columns?.call(NamedSeason.t),
      transaction: transaction,
    );
  }

  Future<List<NamedSeason>> delete(
    _i1.Session session,
    List<NamedSeason> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<NamedSeason>(
      rows,
      transaction: transaction,
    );
  }

  Future<NamedSeason> deleteRow(
    _i1.Session session,
    NamedSeason row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NamedSeason>(
      row,
      transaction: transaction,
    );
  }

  Future<List<NamedSeason>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<NamedSeasonTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<NamedSeason>(
      where: where(NamedSeason.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<NamedSeasonTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<NamedSeason>(
      where: where?.call(NamedSeason.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
