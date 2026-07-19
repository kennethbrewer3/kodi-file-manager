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

abstract class NfoSnapshot implements _i1.SerializableModel {
  NfoSnapshot._({
    this.id,
    required this.mediaKind,
    required this.mediaId,
    required this.filePath,
    required this.originalXml,
    this.lastExportedXml,
    required this.importedAt,
    this.exportedAt,
  });

  factory NfoSnapshot({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String filePath,
    required String originalXml,
    String? lastExportedXml,
    required DateTime importedAt,
    DateTime? exportedAt,
  }) = _NfoSnapshotImpl;

  factory NfoSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return NfoSnapshot(
      id: jsonSerialization['id'] as int?,
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      filePath: jsonSerialization['filePath'] as String,
      originalXml: jsonSerialization['originalXml'] as String,
      lastExportedXml: jsonSerialization['lastExportedXml'] as String?,
      importedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['importedAt']),
      exportedAt: jsonSerialization['exportedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['exportedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _i2.MediaKind mediaKind;

  int mediaId;

  String filePath;

  String originalXml;

  String? lastExportedXml;

  DateTime importedAt;

  DateTime? exportedAt;

  NfoSnapshot copyWith({
    int? id,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? filePath,
    String? originalXml,
    String? lastExportedXml,
    DateTime? importedAt,
    DateTime? exportedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'filePath': filePath,
      'originalXml': originalXml,
      if (lastExportedXml != null) 'lastExportedXml': lastExportedXml,
      'importedAt': importedAt.toJson(),
      if (exportedAt != null) 'exportedAt': exportedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NfoSnapshotImpl extends NfoSnapshot {
  _NfoSnapshotImpl({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String filePath,
    required String originalXml,
    String? lastExportedXml,
    required DateTime importedAt,
    DateTime? exportedAt,
  }) : super._(
          id: id,
          mediaKind: mediaKind,
          mediaId: mediaId,
          filePath: filePath,
          originalXml: originalXml,
          lastExportedXml: lastExportedXml,
          importedAt: importedAt,
          exportedAt: exportedAt,
        );

  @override
  NfoSnapshot copyWith({
    Object? id = _Undefined,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? filePath,
    String? originalXml,
    Object? lastExportedXml = _Undefined,
    DateTime? importedAt,
    Object? exportedAt = _Undefined,
  }) {
    return NfoSnapshot(
      id: id is int? ? id : this.id,
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      filePath: filePath ?? this.filePath,
      originalXml: originalXml ?? this.originalXml,
      lastExportedXml:
          lastExportedXml is String? ? lastExportedXml : this.lastExportedXml,
      importedAt: importedAt ?? this.importedAt,
      exportedAt: exportedAt is DateTime? ? exportedAt : this.exportedAt,
    );
  }
}
