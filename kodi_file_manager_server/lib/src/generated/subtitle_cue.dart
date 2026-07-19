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

abstract class SubtitleCue extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  SubtitleCue._({
    int? id,
    required this.trackId,
    required this.index,
    required this.startMs,
    required this.endMs,
    required this.text,
  }) : super(id);

  factory SubtitleCue({
    int? id,
    required int trackId,
    required int index,
    required int startMs,
    required int endMs,
    required String text,
  }) = _SubtitleCueImpl;

  factory SubtitleCue.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubtitleCue(
      id: jsonSerialization['id'] as int?,
      trackId: jsonSerialization['trackId'] as int,
      index: jsonSerialization['index'] as int,
      startMs: jsonSerialization['startMs'] as int,
      endMs: jsonSerialization['endMs'] as int,
      text: jsonSerialization['text'] as String,
    );
  }

  static final t = SubtitleCueTable();

  static const db = SubtitleCueRepository._();

  int trackId;

  int index;

  int startMs;

  int endMs;

  String text;

  @override
  _i1.Table get table => t;

  SubtitleCue copyWith({
    int? id,
    int? trackId,
    int? index,
    int? startMs,
    int? endMs,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'trackId': trackId,
      'index': index,
      'startMs': startMs,
      'endMs': endMs,
      'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'trackId': trackId,
      'index': index,
      'startMs': startMs,
      'endMs': endMs,
      'text': text,
    };
  }

  static SubtitleCueInclude include() {
    return SubtitleCueInclude._();
  }

  static SubtitleCueIncludeList includeList({
    _i1.WhereExpressionBuilder<SubtitleCueTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SubtitleCueTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SubtitleCueTable>? orderByList,
    SubtitleCueInclude? include,
  }) {
    return SubtitleCueIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SubtitleCue.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SubtitleCue.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubtitleCueImpl extends SubtitleCue {
  _SubtitleCueImpl({
    int? id,
    required int trackId,
    required int index,
    required int startMs,
    required int endMs,
    required String text,
  }) : super._(
          id: id,
          trackId: trackId,
          index: index,
          startMs: startMs,
          endMs: endMs,
          text: text,
        );

  @override
  SubtitleCue copyWith({
    Object? id = _Undefined,
    int? trackId,
    int? index,
    int? startMs,
    int? endMs,
    String? text,
  }) {
    return SubtitleCue(
      id: id is int? ? id : this.id,
      trackId: trackId ?? this.trackId,
      index: index ?? this.index,
      startMs: startMs ?? this.startMs,
      endMs: endMs ?? this.endMs,
      text: text ?? this.text,
    );
  }
}

class SubtitleCueTable extends _i1.Table {
  SubtitleCueTable({super.tableRelation}) : super(tableName: 'subtitle_cue') {
    trackId = _i1.ColumnInt(
      'trackId',
      this,
    );
    index = _i1.ColumnInt(
      'index',
      this,
    );
    startMs = _i1.ColumnInt(
      'startMs',
      this,
    );
    endMs = _i1.ColumnInt(
      'endMs',
      this,
    );
    text = _i1.ColumnString(
      'text',
      this,
    );
  }

  late final _i1.ColumnInt trackId;

  late final _i1.ColumnInt index;

  late final _i1.ColumnInt startMs;

  late final _i1.ColumnInt endMs;

  late final _i1.ColumnString text;

  @override
  List<_i1.Column> get columns => [
        id,
        trackId,
        index,
        startMs,
        endMs,
        text,
      ];
}

class SubtitleCueInclude extends _i1.IncludeObject {
  SubtitleCueInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => SubtitleCue.t;
}

class SubtitleCueIncludeList extends _i1.IncludeList {
  SubtitleCueIncludeList._({
    _i1.WhereExpressionBuilder<SubtitleCueTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SubtitleCue.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => SubtitleCue.t;
}

class SubtitleCueRepository {
  const SubtitleCueRepository._();

  Future<List<SubtitleCue>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SubtitleCueTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SubtitleCueTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SubtitleCueTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<SubtitleCue>(
      where: where?.call(SubtitleCue.t),
      orderBy: orderBy?.call(SubtitleCue.t),
      orderByList: orderByList?.call(SubtitleCue.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<SubtitleCue?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SubtitleCueTable>? where,
    int? offset,
    _i1.OrderByBuilder<SubtitleCueTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SubtitleCueTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<SubtitleCue>(
      where: where?.call(SubtitleCue.t),
      orderBy: orderBy?.call(SubtitleCue.t),
      orderByList: orderByList?.call(SubtitleCue.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<SubtitleCue?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<SubtitleCue>(
      id,
      transaction: transaction,
    );
  }

  Future<List<SubtitleCue>> insert(
    _i1.Session session,
    List<SubtitleCue> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<SubtitleCue>(
      rows,
      transaction: transaction,
    );
  }

  Future<SubtitleCue> insertRow(
    _i1.Session session,
    SubtitleCue row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SubtitleCue>(
      row,
      transaction: transaction,
    );
  }

  Future<List<SubtitleCue>> update(
    _i1.Session session,
    List<SubtitleCue> rows, {
    _i1.ColumnSelections<SubtitleCueTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SubtitleCue>(
      rows,
      columns: columns?.call(SubtitleCue.t),
      transaction: transaction,
    );
  }

  Future<SubtitleCue> updateRow(
    _i1.Session session,
    SubtitleCue row, {
    _i1.ColumnSelections<SubtitleCueTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SubtitleCue>(
      row,
      columns: columns?.call(SubtitleCue.t),
      transaction: transaction,
    );
  }

  Future<List<SubtitleCue>> delete(
    _i1.Session session,
    List<SubtitleCue> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SubtitleCue>(
      rows,
      transaction: transaction,
    );
  }

  Future<SubtitleCue> deleteRow(
    _i1.Session session,
    SubtitleCue row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SubtitleCue>(
      row,
      transaction: transaction,
    );
  }

  Future<List<SubtitleCue>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SubtitleCueTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SubtitleCue>(
      where: where(SubtitleCue.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SubtitleCueTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SubtitleCue>(
      where: where?.call(SubtitleCue.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
