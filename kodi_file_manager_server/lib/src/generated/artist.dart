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

abstract class Artist extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  Artist._({
    int? id,
    required this.name,
    this.sortName,
    this.artistType,
    this.gender,
    this.disambiguation,
    this.genres,
    this.styles,
    this.moods,
    this.yearsActive,
    this.born,
    this.formed,
    this.biography,
    this.died,
    this.disbanded,
    this.musicBrainzArtistId,
    this.nfoPath,
    this.directoryPath,
    required this.createdAt,
    required this.updatedAt,
  }) : super(id);

  factory Artist({
    int? id,
    required String name,
    String? sortName,
    String? artistType,
    String? gender,
    String? disambiguation,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? yearsActive,
    String? born,
    String? formed,
    String? biography,
    String? died,
    String? disbanded,
    String? musicBrainzArtistId,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ArtistImpl;

  factory Artist.fromJson(Map<String, dynamic> jsonSerialization) {
    return Artist(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      sortName: jsonSerialization['sortName'] as String?,
      artistType: jsonSerialization['artistType'] as String?,
      gender: jsonSerialization['gender'] as String?,
      disambiguation: jsonSerialization['disambiguation'] as String?,
      genres: (jsonSerialization['genres'] as List?)
          ?.map((e) => e as String)
          .toList(),
      styles: (jsonSerialization['styles'] as List?)
          ?.map((e) => e as String)
          .toList(),
      moods: (jsonSerialization['moods'] as List?)
          ?.map((e) => e as String)
          .toList(),
      yearsActive: (jsonSerialization['yearsActive'] as List?)
          ?.map((e) => e as String)
          .toList(),
      born: jsonSerialization['born'] as String?,
      formed: jsonSerialization['formed'] as String?,
      biography: jsonSerialization['biography'] as String?,
      died: jsonSerialization['died'] as String?,
      disbanded: jsonSerialization['disbanded'] as String?,
      musicBrainzArtistId: jsonSerialization['musicBrainzArtistId'] as String?,
      nfoPath: jsonSerialization['nfoPath'] as String?,
      directoryPath: jsonSerialization['directoryPath'] as String?,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ArtistTable();

  static const db = ArtistRepository._();

  String name;

  String? sortName;

  String? artistType;

  String? gender;

  String? disambiguation;

  List<String>? genres;

  List<String>? styles;

  List<String>? moods;

  List<String>? yearsActive;

  String? born;

  String? formed;

  String? biography;

  String? died;

  String? disbanded;

  String? musicBrainzArtistId;

  String? nfoPath;

  String? directoryPath;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table get table => t;

  Artist copyWith({
    int? id,
    String? name,
    String? sortName,
    String? artistType,
    String? gender,
    String? disambiguation,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? yearsActive,
    String? born,
    String? formed,
    String? biography,
    String? died,
    String? disbanded,
    String? musicBrainzArtistId,
    String? nfoPath,
    String? directoryPath,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (sortName != null) 'sortName': sortName,
      if (artistType != null) 'artistType': artistType,
      if (gender != null) 'gender': gender,
      if (disambiguation != null) 'disambiguation': disambiguation,
      if (genres != null) 'genres': genres?.toJson(),
      if (styles != null) 'styles': styles?.toJson(),
      if (moods != null) 'moods': moods?.toJson(),
      if (yearsActive != null) 'yearsActive': yearsActive?.toJson(),
      if (born != null) 'born': born,
      if (formed != null) 'formed': formed,
      if (biography != null) 'biography': biography,
      if (died != null) 'died': died,
      if (disbanded != null) 'disbanded': disbanded,
      if (musicBrainzArtistId != null)
        'musicBrainzArtistId': musicBrainzArtistId,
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
      'name': name,
      if (sortName != null) 'sortName': sortName,
      if (artistType != null) 'artistType': artistType,
      if (gender != null) 'gender': gender,
      if (disambiguation != null) 'disambiguation': disambiguation,
      if (genres != null) 'genres': genres?.toJson(),
      if (styles != null) 'styles': styles?.toJson(),
      if (moods != null) 'moods': moods?.toJson(),
      if (yearsActive != null) 'yearsActive': yearsActive?.toJson(),
      if (born != null) 'born': born,
      if (formed != null) 'formed': formed,
      if (biography != null) 'biography': biography,
      if (died != null) 'died': died,
      if (disbanded != null) 'disbanded': disbanded,
      if (musicBrainzArtistId != null)
        'musicBrainzArtistId': musicBrainzArtistId,
      if (nfoPath != null) 'nfoPath': nfoPath,
      if (directoryPath != null) 'directoryPath': directoryPath,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ArtistInclude include() {
    return ArtistInclude._();
  }

  static ArtistIncludeList includeList({
    _i1.WhereExpressionBuilder<ArtistTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ArtistTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ArtistTable>? orderByList,
    ArtistInclude? include,
  }) {
    return ArtistIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Artist.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Artist.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ArtistImpl extends Artist {
  _ArtistImpl({
    int? id,
    required String name,
    String? sortName,
    String? artistType,
    String? gender,
    String? disambiguation,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? yearsActive,
    String? born,
    String? formed,
    String? biography,
    String? died,
    String? disbanded,
    String? musicBrainzArtistId,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          name: name,
          sortName: sortName,
          artistType: artistType,
          gender: gender,
          disambiguation: disambiguation,
          genres: genres,
          styles: styles,
          moods: moods,
          yearsActive: yearsActive,
          born: born,
          formed: formed,
          biography: biography,
          died: died,
          disbanded: disbanded,
          musicBrainzArtistId: musicBrainzArtistId,
          nfoPath: nfoPath,
          directoryPath: directoryPath,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  @override
  Artist copyWith({
    Object? id = _Undefined,
    String? name,
    Object? sortName = _Undefined,
    Object? artistType = _Undefined,
    Object? gender = _Undefined,
    Object? disambiguation = _Undefined,
    Object? genres = _Undefined,
    Object? styles = _Undefined,
    Object? moods = _Undefined,
    Object? yearsActive = _Undefined,
    Object? born = _Undefined,
    Object? formed = _Undefined,
    Object? biography = _Undefined,
    Object? died = _Undefined,
    Object? disbanded = _Undefined,
    Object? musicBrainzArtistId = _Undefined,
    Object? nfoPath = _Undefined,
    Object? directoryPath = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Artist(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      sortName: sortName is String? ? sortName : this.sortName,
      artistType: artistType is String? ? artistType : this.artistType,
      gender: gender is String? ? gender : this.gender,
      disambiguation:
          disambiguation is String? ? disambiguation : this.disambiguation,
      genres: genres is List<String>?
          ? genres
          : this.genres?.map((e0) => e0).toList(),
      styles: styles is List<String>?
          ? styles
          : this.styles?.map((e0) => e0).toList(),
      moods:
          moods is List<String>? ? moods : this.moods?.map((e0) => e0).toList(),
      yearsActive: yearsActive is List<String>?
          ? yearsActive
          : this.yearsActive?.map((e0) => e0).toList(),
      born: born is String? ? born : this.born,
      formed: formed is String? ? formed : this.formed,
      biography: biography is String? ? biography : this.biography,
      died: died is String? ? died : this.died,
      disbanded: disbanded is String? ? disbanded : this.disbanded,
      musicBrainzArtistId: musicBrainzArtistId is String?
          ? musicBrainzArtistId
          : this.musicBrainzArtistId,
      nfoPath: nfoPath is String? ? nfoPath : this.nfoPath,
      directoryPath:
          directoryPath is String? ? directoryPath : this.directoryPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ArtistTable extends _i1.Table {
  ArtistTable({super.tableRelation}) : super(tableName: 'artist') {
    name = _i1.ColumnString(
      'name',
      this,
    );
    sortName = _i1.ColumnString(
      'sortName',
      this,
    );
    artistType = _i1.ColumnString(
      'artistType',
      this,
    );
    gender = _i1.ColumnString(
      'gender',
      this,
    );
    disambiguation = _i1.ColumnString(
      'disambiguation',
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
    yearsActive = _i1.ColumnSerializable(
      'yearsActive',
      this,
    );
    born = _i1.ColumnString(
      'born',
      this,
    );
    formed = _i1.ColumnString(
      'formed',
      this,
    );
    biography = _i1.ColumnString(
      'biography',
      this,
    );
    died = _i1.ColumnString(
      'died',
      this,
    );
    disbanded = _i1.ColumnString(
      'disbanded',
      this,
    );
    musicBrainzArtistId = _i1.ColumnString(
      'musicBrainzArtistId',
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

  late final _i1.ColumnString name;

  late final _i1.ColumnString sortName;

  late final _i1.ColumnString artistType;

  late final _i1.ColumnString gender;

  late final _i1.ColumnString disambiguation;

  late final _i1.ColumnSerializable genres;

  late final _i1.ColumnSerializable styles;

  late final _i1.ColumnSerializable moods;

  late final _i1.ColumnSerializable yearsActive;

  late final _i1.ColumnString born;

  late final _i1.ColumnString formed;

  late final _i1.ColumnString biography;

  late final _i1.ColumnString died;

  late final _i1.ColumnString disbanded;

  late final _i1.ColumnString musicBrainzArtistId;

  late final _i1.ColumnString nfoPath;

  late final _i1.ColumnString directoryPath;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        name,
        sortName,
        artistType,
        gender,
        disambiguation,
        genres,
        styles,
        moods,
        yearsActive,
        born,
        formed,
        biography,
        died,
        disbanded,
        musicBrainzArtistId,
        nfoPath,
        directoryPath,
        createdAt,
        updatedAt,
      ];
}

class ArtistInclude extends _i1.IncludeObject {
  ArtistInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => Artist.t;
}

class ArtistIncludeList extends _i1.IncludeList {
  ArtistIncludeList._({
    _i1.WhereExpressionBuilder<ArtistTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Artist.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Artist.t;
}

class ArtistRepository {
  const ArtistRepository._();

  Future<List<Artist>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ArtistTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ArtistTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ArtistTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Artist>(
      where: where?.call(Artist.t),
      orderBy: orderBy?.call(Artist.t),
      orderByList: orderByList?.call(Artist.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Artist?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ArtistTable>? where,
    int? offset,
    _i1.OrderByBuilder<ArtistTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ArtistTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Artist>(
      where: where?.call(Artist.t),
      orderBy: orderBy?.call(Artist.t),
      orderByList: orderByList?.call(Artist.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Artist?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Artist>(
      id,
      transaction: transaction,
    );
  }

  Future<List<Artist>> insert(
    _i1.Session session,
    List<Artist> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Artist>(
      rows,
      transaction: transaction,
    );
  }

  Future<Artist> insertRow(
    _i1.Session session,
    Artist row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Artist>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Artist>> update(
    _i1.Session session,
    List<Artist> rows, {
    _i1.ColumnSelections<ArtistTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Artist>(
      rows,
      columns: columns?.call(Artist.t),
      transaction: transaction,
    );
  }

  Future<Artist> updateRow(
    _i1.Session session,
    Artist row, {
    _i1.ColumnSelections<ArtistTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Artist>(
      row,
      columns: columns?.call(Artist.t),
      transaction: transaction,
    );
  }

  Future<List<Artist>> delete(
    _i1.Session session,
    List<Artist> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Artist>(
      rows,
      transaction: transaction,
    );
  }

  Future<Artist> deleteRow(
    _i1.Session session,
    Artist row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Artist>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Artist>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ArtistTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Artist>(
      where: where(Artist.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ArtistTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Artist>(
      where: where?.call(Artist.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
