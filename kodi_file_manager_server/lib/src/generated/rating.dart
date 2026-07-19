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

abstract class Rating extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  Rating._({
    int? id,
    required this.mediaKind,
    required this.mediaId,
    required this.name,
    required this.value,
    this.votes,
    this.max,
    bool? isDefault,
  })  : isDefault = isDefault ?? false,
        super(id);

  factory Rating({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String name,
    required double value,
    int? votes,
    double? max,
    bool? isDefault,
  }) = _RatingImpl;

  factory Rating.fromJson(Map<String, dynamic> jsonSerialization) {
    return Rating(
      id: jsonSerialization['id'] as int?,
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      name: jsonSerialization['name'] as String,
      value: (jsonSerialization['value'] as num).toDouble(),
      votes: jsonSerialization['votes'] as int?,
      max: (jsonSerialization['max'] as num?)?.toDouble(),
      isDefault: jsonSerialization['isDefault'] as bool,
    );
  }

  static final t = RatingTable();

  static const db = RatingRepository._();

  _i2.MediaKind mediaKind;

  int mediaId;

  String name;

  double value;

  int? votes;

  double? max;

  bool isDefault;

  @override
  _i1.Table get table => t;

  Rating copyWith({
    int? id,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? name,
    double? value,
    int? votes,
    double? max,
    bool? isDefault,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'name': name,
      'value': value,
      if (votes != null) 'votes': votes,
      if (max != null) 'max': max,
      'isDefault': isDefault,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'name': name,
      'value': value,
      if (votes != null) 'votes': votes,
      if (max != null) 'max': max,
      'isDefault': isDefault,
    };
  }

  static RatingInclude include() {
    return RatingInclude._();
  }

  static RatingIncludeList includeList({
    _i1.WhereExpressionBuilder<RatingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RatingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RatingTable>? orderByList,
    RatingInclude? include,
  }) {
    return RatingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Rating.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Rating.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RatingImpl extends Rating {
  _RatingImpl({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String name,
    required double value,
    int? votes,
    double? max,
    bool? isDefault,
  }) : super._(
          id: id,
          mediaKind: mediaKind,
          mediaId: mediaId,
          name: name,
          value: value,
          votes: votes,
          max: max,
          isDefault: isDefault,
        );

  @override
  Rating copyWith({
    Object? id = _Undefined,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? name,
    double? value,
    Object? votes = _Undefined,
    Object? max = _Undefined,
    bool? isDefault,
  }) {
    return Rating(
      id: id is int? ? id : this.id,
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      name: name ?? this.name,
      value: value ?? this.value,
      votes: votes is int? ? votes : this.votes,
      max: max is double? ? max : this.max,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}

class RatingTable extends _i1.Table {
  RatingTable({super.tableRelation}) : super(tableName: 'rating') {
    mediaKind = _i1.ColumnEnum(
      'mediaKind',
      this,
      _i1.EnumSerialization.byIndex,
    );
    mediaId = _i1.ColumnInt(
      'mediaId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    value = _i1.ColumnDouble(
      'value',
      this,
    );
    votes = _i1.ColumnInt(
      'votes',
      this,
    );
    max = _i1.ColumnDouble(
      'max',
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

  late final _i1.ColumnString name;

  late final _i1.ColumnDouble value;

  late final _i1.ColumnInt votes;

  late final _i1.ColumnDouble max;

  late final _i1.ColumnBool isDefault;

  @override
  List<_i1.Column> get columns => [
        id,
        mediaKind,
        mediaId,
        name,
        value,
        votes,
        max,
        isDefault,
      ];
}

class RatingInclude extends _i1.IncludeObject {
  RatingInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => Rating.t;
}

class RatingIncludeList extends _i1.IncludeList {
  RatingIncludeList._({
    _i1.WhereExpressionBuilder<RatingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Rating.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Rating.t;
}

class RatingRepository {
  const RatingRepository._();

  Future<List<Rating>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RatingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RatingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RatingTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Rating>(
      where: where?.call(Rating.t),
      orderBy: orderBy?.call(Rating.t),
      orderByList: orderByList?.call(Rating.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Rating?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RatingTable>? where,
    int? offset,
    _i1.OrderByBuilder<RatingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RatingTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Rating>(
      where: where?.call(Rating.t),
      orderBy: orderBy?.call(Rating.t),
      orderByList: orderByList?.call(Rating.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Rating?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Rating>(
      id,
      transaction: transaction,
    );
  }

  Future<List<Rating>> insert(
    _i1.Session session,
    List<Rating> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Rating>(
      rows,
      transaction: transaction,
    );
  }

  Future<Rating> insertRow(
    _i1.Session session,
    Rating row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Rating>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Rating>> update(
    _i1.Session session,
    List<Rating> rows, {
    _i1.ColumnSelections<RatingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Rating>(
      rows,
      columns: columns?.call(Rating.t),
      transaction: transaction,
    );
  }

  Future<Rating> updateRow(
    _i1.Session session,
    Rating row, {
    _i1.ColumnSelections<RatingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Rating>(
      row,
      columns: columns?.call(Rating.t),
      transaction: transaction,
    );
  }

  Future<List<Rating>> delete(
    _i1.Session session,
    List<Rating> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Rating>(
      rows,
      transaction: transaction,
    );
  }

  Future<Rating> deleteRow(
    _i1.Session session,
    Rating row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Rating>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Rating>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<RatingTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Rating>(
      where: where(Rating.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RatingTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Rating>(
      where: where?.call(Rating.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
