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

abstract class Artwork extends _i1.TableRow
    implements _i1.ProtocolSerialization {
  Artwork._({
    int? id,
    required this.mediaKind,
    required this.mediaId,
    required this.aspect,
    this.type,
    this.season,
    required this.url,
    this.preview,
    this.dim,
    this.colors,
    this.spoof,
    this.cache,
    this.localImagePath,
    this.imageContentType,
    int? sortOrder,
  })  : sortOrder = sortOrder ?? 0,
        super(id);

  factory Artwork({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String aspect,
    String? type,
    int? season,
    required String url,
    String? preview,
    String? dim,
    String? colors,
    String? spoof,
    String? cache,
    String? localImagePath,
    String? imageContentType,
    int? sortOrder,
  }) = _ArtworkImpl;

  factory Artwork.fromJson(Map<String, dynamic> jsonSerialization) {
    return Artwork(
      id: jsonSerialization['id'] as int?,
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      aspect: jsonSerialization['aspect'] as String,
      type: jsonSerialization['type'] as String?,
      season: jsonSerialization['season'] as int?,
      url: jsonSerialization['url'] as String,
      preview: jsonSerialization['preview'] as String?,
      dim: jsonSerialization['dim'] as String?,
      colors: jsonSerialization['colors'] as String?,
      spoof: jsonSerialization['spoof'] as String?,
      cache: jsonSerialization['cache'] as String?,
      localImagePath: jsonSerialization['localImagePath'] as String?,
      imageContentType: jsonSerialization['imageContentType'] as String?,
      sortOrder: jsonSerialization['sortOrder'] as int,
    );
  }

  static final t = ArtworkTable();

  static const db = ArtworkRepository._();

  _i2.MediaKind mediaKind;

  int mediaId;

  String aspect;

  String? type;

  int? season;

  String url;

  String? preview;

  String? dim;

  String? colors;

  String? spoof;

  String? cache;

  String? localImagePath;

  String? imageContentType;

  int sortOrder;

  @override
  _i1.Table get table => t;

  Artwork copyWith({
    int? id,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? aspect,
    String? type,
    int? season,
    String? url,
    String? preview,
    String? dim,
    String? colors,
    String? spoof,
    String? cache,
    String? localImagePath,
    String? imageContentType,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'aspect': aspect,
      if (type != null) 'type': type,
      if (season != null) 'season': season,
      'url': url,
      if (preview != null) 'preview': preview,
      if (dim != null) 'dim': dim,
      if (colors != null) 'colors': colors,
      if (spoof != null) 'spoof': spoof,
      if (cache != null) 'cache': cache,
      if (localImagePath != null) 'localImagePath': localImagePath,
      if (imageContentType != null) 'imageContentType': imageContentType,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'aspect': aspect,
      if (type != null) 'type': type,
      if (season != null) 'season': season,
      'url': url,
      if (preview != null) 'preview': preview,
      if (dim != null) 'dim': dim,
      if (colors != null) 'colors': colors,
      if (spoof != null) 'spoof': spoof,
      if (cache != null) 'cache': cache,
      if (localImagePath != null) 'localImagePath': localImagePath,
      if (imageContentType != null) 'imageContentType': imageContentType,
      'sortOrder': sortOrder,
    };
  }

  static ArtworkInclude include() {
    return ArtworkInclude._();
  }

  static ArtworkIncludeList includeList({
    _i1.WhereExpressionBuilder<ArtworkTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ArtworkTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ArtworkTable>? orderByList,
    ArtworkInclude? include,
  }) {
    return ArtworkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Artwork.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Artwork.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ArtworkImpl extends Artwork {
  _ArtworkImpl({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String aspect,
    String? type,
    int? season,
    required String url,
    String? preview,
    String? dim,
    String? colors,
    String? spoof,
    String? cache,
    String? localImagePath,
    String? imageContentType,
    int? sortOrder,
  }) : super._(
          id: id,
          mediaKind: mediaKind,
          mediaId: mediaId,
          aspect: aspect,
          type: type,
          season: season,
          url: url,
          preview: preview,
          dim: dim,
          colors: colors,
          spoof: spoof,
          cache: cache,
          localImagePath: localImagePath,
          imageContentType: imageContentType,
          sortOrder: sortOrder,
        );

  @override
  Artwork copyWith({
    Object? id = _Undefined,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? aspect,
    Object? type = _Undefined,
    Object? season = _Undefined,
    String? url,
    Object? preview = _Undefined,
    Object? dim = _Undefined,
    Object? colors = _Undefined,
    Object? spoof = _Undefined,
    Object? cache = _Undefined,
    Object? localImagePath = _Undefined,
    Object? imageContentType = _Undefined,
    int? sortOrder,
  }) {
    return Artwork(
      id: id is int? ? id : this.id,
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      aspect: aspect ?? this.aspect,
      type: type is String? ? type : this.type,
      season: season is int? ? season : this.season,
      url: url ?? this.url,
      preview: preview is String? ? preview : this.preview,
      dim: dim is String? ? dim : this.dim,
      colors: colors is String? ? colors : this.colors,
      spoof: spoof is String? ? spoof : this.spoof,
      cache: cache is String? ? cache : this.cache,
      localImagePath:
          localImagePath is String? ? localImagePath : this.localImagePath,
      imageContentType: imageContentType is String?
          ? imageContentType
          : this.imageContentType,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

class ArtworkTable extends _i1.Table {
  ArtworkTable({super.tableRelation}) : super(tableName: 'artwork') {
    mediaKind = _i1.ColumnEnum(
      'mediaKind',
      this,
      _i1.EnumSerialization.byIndex,
    );
    mediaId = _i1.ColumnInt(
      'mediaId',
      this,
    );
    aspect = _i1.ColumnString(
      'aspect',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    season = _i1.ColumnInt(
      'season',
      this,
    );
    url = _i1.ColumnString(
      'url',
      this,
    );
    preview = _i1.ColumnString(
      'preview',
      this,
    );
    dim = _i1.ColumnString(
      'dim',
      this,
    );
    colors = _i1.ColumnString(
      'colors',
      this,
    );
    spoof = _i1.ColumnString(
      'spoof',
      this,
    );
    cache = _i1.ColumnString(
      'cache',
      this,
    );
    localImagePath = _i1.ColumnString(
      'localImagePath',
      this,
    );
    imageContentType = _i1.ColumnString(
      'imageContentType',
      this,
    );
    sortOrder = _i1.ColumnInt(
      'sortOrder',
      this,
      hasDefault: true,
    );
  }

  late final _i1.ColumnEnum<_i2.MediaKind> mediaKind;

  late final _i1.ColumnInt mediaId;

  late final _i1.ColumnString aspect;

  late final _i1.ColumnString type;

  late final _i1.ColumnInt season;

  late final _i1.ColumnString url;

  late final _i1.ColumnString preview;

  late final _i1.ColumnString dim;

  late final _i1.ColumnString colors;

  late final _i1.ColumnString spoof;

  late final _i1.ColumnString cache;

  late final _i1.ColumnString localImagePath;

  late final _i1.ColumnString imageContentType;

  late final _i1.ColumnInt sortOrder;

  @override
  List<_i1.Column> get columns => [
        id,
        mediaKind,
        mediaId,
        aspect,
        type,
        season,
        url,
        preview,
        dim,
        colors,
        spoof,
        cache,
        localImagePath,
        imageContentType,
        sortOrder,
      ];
}

class ArtworkInclude extends _i1.IncludeObject {
  ArtworkInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => Artwork.t;
}

class ArtworkIncludeList extends _i1.IncludeList {
  ArtworkIncludeList._({
    _i1.WhereExpressionBuilder<ArtworkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Artwork.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Artwork.t;
}

class ArtworkRepository {
  const ArtworkRepository._();

  Future<List<Artwork>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ArtworkTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ArtworkTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ArtworkTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Artwork>(
      where: where?.call(Artwork.t),
      orderBy: orderBy?.call(Artwork.t),
      orderByList: orderByList?.call(Artwork.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Artwork?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ArtworkTable>? where,
    int? offset,
    _i1.OrderByBuilder<ArtworkTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ArtworkTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Artwork>(
      where: where?.call(Artwork.t),
      orderBy: orderBy?.call(Artwork.t),
      orderByList: orderByList?.call(Artwork.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  Future<Artwork?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Artwork>(
      id,
      transaction: transaction,
    );
  }

  Future<List<Artwork>> insert(
    _i1.Session session,
    List<Artwork> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Artwork>(
      rows,
      transaction: transaction,
    );
  }

  Future<Artwork> insertRow(
    _i1.Session session,
    Artwork row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Artwork>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Artwork>> update(
    _i1.Session session,
    List<Artwork> rows, {
    _i1.ColumnSelections<ArtworkTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Artwork>(
      rows,
      columns: columns?.call(Artwork.t),
      transaction: transaction,
    );
  }

  Future<Artwork> updateRow(
    _i1.Session session,
    Artwork row, {
    _i1.ColumnSelections<ArtworkTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Artwork>(
      row,
      columns: columns?.call(Artwork.t),
      transaction: transaction,
    );
  }

  Future<List<Artwork>> delete(
    _i1.Session session,
    List<Artwork> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Artwork>(
      rows,
      transaction: transaction,
    );
  }

  Future<Artwork> deleteRow(
    _i1.Session session,
    Artwork row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Artwork>(
      row,
      transaction: transaction,
    );
  }

  Future<List<Artwork>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ArtworkTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Artwork>(
      where: where(Artwork.t),
      transaction: transaction,
    );
  }

  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ArtworkTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Artwork>(
      where: where?.call(Artwork.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
