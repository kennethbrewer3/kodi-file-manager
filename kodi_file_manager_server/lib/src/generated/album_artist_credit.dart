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

abstract class AlbumArtistCredit extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  AlbumArtistCredit._({
    int? id,
    required this.albumId,
    required this.artistName,
    this.musicBrainzArtistId,
    int? sortOrder,
  })  : sortOrder = sortOrder ?? 0,
        super(id);

  factory AlbumArtistCredit({
    int? id,
    required int albumId,
    required String artistName,
    String? musicBrainzArtistId,
    int? sortOrder,
  }) = _AlbumArtistCreditImpl;

  factory AlbumArtistCredit.fromJson(Map<String, dynamic> jsonSerialization) {
    return AlbumArtistCredit(
      id: jsonSerialization['id'] as int?,
      albumId: jsonSerialization['albumId'] as int,
      artistName: jsonSerialization['artistName'] as String,
      musicBrainzArtistId: jsonSerialization['musicBrainzArtistId'] as String?,
      sortOrder: jsonSerialization['sortOrder'] as int,
    );
  }

  static final t = AlbumArtistCreditTable();

  static const db = AlbumArtistCreditRepository._();

  int albumId;

  String artistName;

  String? musicBrainzArtistId;

  int sortOrder;

  @override
  _i1.Table get table => t;

  AlbumArtistCredit copyWith({
    int? id,
    int? albumId,
    String? artistName,
    String? musicBrainzArtistId,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'albumId': albumId,
      'artistName': artistName,
      if (musicBrainzArtistId != null)
        'musicBrainzArtistId': musicBrainzArtistId,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'albumId': albumId,
      'artistName': artistName,
      if (musicBrainzArtistId != null)
        'musicBrainzArtistId': musicBrainzArtistId,
      'sortOrder': sortOrder,
    };
  }

  static AlbumArtistCreditInclude include() {
    return AlbumArtistCreditInclude._();
  }

  static AlbumArtistCreditIncludeList includeList({
    _i1.WhereExpressionBuilder<AlbumArtistCreditTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AlbumArtistCreditTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AlbumArtistCreditTable>? orderByList,
    AlbumArtistCreditInclude? include,
  }) {
    return AlbumArtistCreditIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AlbumArtistCredit.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AlbumArtistCredit.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AlbumArtistCreditImpl extends AlbumArtistCredit {
  _AlbumArtistCreditImpl({
    int? id,
    required int albumId,
    required String artistName,
    String? musicBrainzArtistId,
    int? sortOrder,
  }) : super._(
          id: id,
          albumId: albumId,
          artistName: artistName,
          musicBrainzArtistId: musicBrainzArtistId,
          sortOrder: sortOrder,
        );

  @override
  AlbumArtistCredit copyWith({
    Object? id = _Undefined,
    int? albumId,
    String? artistName,
    Object? musicBrainzArtistId = _Undefined,
    int? sortOrder,
  }) {
    return AlbumArtistCredit(
      id: id is int? ? id : this.id,
      albumId: albumId ?? this.albumId,
      artistName: artistName ?? this.artistName,
      musicBrainzArtistId: musicBrainzArtistId is String?
          ? musicBrainzArtistId
          : this.musicBrainzArtistId,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

class AlbumArtistCreditTable extends _i1.Table {
  AlbumArtistCreditTable({super.tableRelation})
      : super(tableName: 'album_artist_credit') {
    albumId = _i1.ColumnInt(
      'albumId',
      this,
    );
    artistName = _i1.ColumnString(
      'artistName',
      this,
    );
    musicBrainzArtistId = _i1.ColumnString(
      'musicBrainzArtistId',
      this,
    );
    sortOrder = _i1.ColumnInt(
      'sortOrder',
      this,
      hasDefault: true,
    );
  }

  late final _i1.ColumnInt albumId;

  late final _i1.ColumnString artistName;

  late final _i1.ColumnString musicBrainzArtistId;

  late final _i1.ColumnInt sortOrder;

  @override
  List<_i1.Column> get columns => [
        id,
        albumId,
        artistName,
        musicBrainzArtistId,
        sortOrder,
      ];
}

class AlbumArtistCreditInclude extends _i1.IncludeObject {
  AlbumArtistCreditInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => AlbumArtistCredit.t;
}

class AlbumArtistCreditIncludeList extends _i1.IncludeList {
  AlbumArtistCreditIncludeList._({
    _i1.WhereExpressionBuilder<AlbumArtistCreditTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AlbumArtistCredit.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => AlbumArtistCredit.t;
}

class AlbumArtistCreditRepository {
  const AlbumArtistCreditRepository._();

  Future<List<AlbumArtistCredit>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AlbumArtistCreditTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AlbumArtistCreditTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AlbumArtistCreditTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<AlbumArtistCredit>(
      where: where?.call(AlbumArtistCredit.t),
      orderBy: orderBy?.call(AlbumArtistCredit.t),
      orderByList: orderByList?.call(AlbumArtistCredit.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<AlbumArtistCredit?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AlbumArtistCreditTable>? where,
    int? offset,
    _i1.OrderByBuilder<AlbumArtistCreditTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AlbumArtistCreditTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<AlbumArtistCredit>(
      where: where?.call(AlbumArtistCredit.t),
      orderBy: orderBy?.call(AlbumArtistCredit.t),
      orderByList: orderByList?.call(AlbumArtistCredit.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<AlbumArtistCredit?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<AlbumArtistCredit>(
      id,
      transaction: transaction,
    );
  }

  Future<List<AlbumArtistCredit>> insert(
    _i1.Session session,
    List<AlbumArtistCredit> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<AlbumArtistCredit>(
      rows,
      transaction: transaction,
    );
  }

  Future<AlbumArtistCredit> insertRow(
    _i1.Session session,
    AlbumArtistCredit row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AlbumArtistCredit>(
      row,
      transaction: transaction,
    );
  }

  Future<List<AlbumArtistCredit>> update(
    _i1.Session session,
    List<AlbumArtistCredit> rows, {
    _i1.ColumnSelections<AlbumArtistCreditTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AlbumArtistCredit>(
      rows,
      columns: columns?.call(AlbumArtistCredit.t),
      transaction: transaction,
    );
  }

  Future<AlbumArtistCredit> updateRow(
    _i1.Session session,
    AlbumArtistCredit row, {
    _i1.ColumnSelections<AlbumArtistCreditTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AlbumArtistCredit>(
      row,
      columns: columns?.call(AlbumArtistCredit.t),
      transaction: transaction,
    );
  }

  Future<List<AlbumArtistCredit>> delete(
    _i1.Session session,
    List<AlbumArtistCredit> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AlbumArtistCredit>(
      rows,
      transaction: transaction,
    );
  }

  Future<AlbumArtistCredit> deleteRow(
    _i1.Session session,
    AlbumArtistCredit row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AlbumArtistCredit>(
      row,
      transaction: transaction,
    );
  }

  Future<List<AlbumArtistCredit>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<AlbumArtistCreditTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AlbumArtistCredit>(
      where: where(AlbumArtistCredit.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AlbumArtistCreditTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AlbumArtistCredit>(
      where: where?.call(AlbumArtistCredit.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
