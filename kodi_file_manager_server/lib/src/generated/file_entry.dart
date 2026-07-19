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

abstract class FileEntry
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  FileEntry._({
    required this.name,
    required this.path,
    required this.isDirectory,
    this.sizeBytes,
    this.modifiedAt,
  });

  factory FileEntry({
    required String name,
    required String path,
    required bool isDirectory,
    int? sizeBytes,
    DateTime? modifiedAt,
  }) = _FileEntryImpl;

  factory FileEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return FileEntry(
      name: jsonSerialization['name'] as String,
      path: jsonSerialization['path'] as String,
      isDirectory: jsonSerialization['isDirectory'] as bool,
      sizeBytes: jsonSerialization['sizeBytes'] as int?,
      modifiedAt: jsonSerialization['modifiedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['modifiedAt']),
    );
  }

  String name;

  String path;

  bool isDirectory;

  int? sizeBytes;

  DateTime? modifiedAt;

  FileEntry copyWith({
    String? name,
    String? path,
    bool? isDirectory,
    int? sizeBytes,
    DateTime? modifiedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'path': path,
      'isDirectory': isDirectory,
      if (sizeBytes != null) 'sizeBytes': sizeBytes,
      if (modifiedAt != null) 'modifiedAt': modifiedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'name': name,
      'path': path,
      'isDirectory': isDirectory,
      if (sizeBytes != null) 'sizeBytes': sizeBytes,
      if (modifiedAt != null) 'modifiedAt': modifiedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FileEntryImpl extends FileEntry {
  _FileEntryImpl({
    required String name,
    required String path,
    required bool isDirectory,
    int? sizeBytes,
    DateTime? modifiedAt,
  }) : super._(
          name: name,
          path: path,
          isDirectory: isDirectory,
          sizeBytes: sizeBytes,
          modifiedAt: modifiedAt,
        );

  @override
  FileEntry copyWith({
    String? name,
    String? path,
    bool? isDirectory,
    Object? sizeBytes = _Undefined,
    Object? modifiedAt = _Undefined,
  }) {
    return FileEntry(
      name: name ?? this.name,
      path: path ?? this.path,
      isDirectory: isDirectory ?? this.isDirectory,
      sizeBytes: sizeBytes is int? ? sizeBytes : this.sizeBytes,
      modifiedAt: modifiedAt is DateTime? ? modifiedAt : this.modifiedAt,
    );
  }
}
