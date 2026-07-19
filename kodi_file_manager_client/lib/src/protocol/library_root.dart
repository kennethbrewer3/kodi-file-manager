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

abstract class LibraryRoot implements _i1.SerializableModel {
  LibraryRoot._({
    this.id,
    required this.name,
    required this.path,
    this.label,
    bool? enabled,
    required this.createdAt,
  }) : enabled = enabled ?? true;

  factory LibraryRoot({
    int? id,
    required String name,
    required String path,
    String? label,
    bool? enabled,
    required DateTime createdAt,
  }) = _LibraryRootImpl;

  factory LibraryRoot.fromJson(Map<String, dynamic> jsonSerialization) {
    return LibraryRoot(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      path: jsonSerialization['path'] as String,
      label: jsonSerialization['label'] as String?,
      enabled: jsonSerialization['enabled'] as bool,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String path;

  String? label;

  bool enabled;

  DateTime createdAt;

  LibraryRoot copyWith({
    int? id,
    String? name,
    String? path,
    String? label,
    bool? enabled,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'path': path,
      if (label != null) 'label': label,
      'enabled': enabled,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LibraryRootImpl extends LibraryRoot {
  _LibraryRootImpl({
    int? id,
    required String name,
    required String path,
    String? label,
    bool? enabled,
    required DateTime createdAt,
  }) : super._(
          id: id,
          name: name,
          path: path,
          label: label,
          enabled: enabled,
          createdAt: createdAt,
        );

  @override
  LibraryRoot copyWith({
    Object? id = _Undefined,
    String? name,
    String? path,
    Object? label = _Undefined,
    bool? enabled,
    DateTime? createdAt,
  }) {
    return LibraryRoot(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      path: path ?? this.path,
      label: label is String? ? label : this.label,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
