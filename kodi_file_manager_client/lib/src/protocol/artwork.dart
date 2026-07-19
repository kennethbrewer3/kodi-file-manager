/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'protocol.dart' as _i2;

abstract class Artwork implements _i1.SerializableModel {
  Artwork._({
    this.id,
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
  }) : sortOrder = sortOrder ?? 0;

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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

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
