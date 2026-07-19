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

abstract class Person implements _i1.SerializableModel {
  Person._({
    this.id,
    required this.name,
    this.thumb,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Person({
    int? id,
    required String name,
    String? thumb,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PersonImpl;

  factory Person.fromJson(Map<String, dynamic> jsonSerialization) {
    return Person(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      thumb: jsonSerialization['thumb'] as String?,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String? thumb;

  DateTime createdAt;

  DateTime updatedAt;

  Person copyWith({
    int? id,
    String? name,
    String? thumb,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (thumb != null) 'thumb': thumb,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PersonImpl extends Person {
  _PersonImpl({
    int? id,
    required String name,
    String? thumb,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          name: name,
          thumb: thumb,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  @override
  Person copyWith({
    Object? id = _Undefined,
    String? name,
    Object? thumb = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Person(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      thumb: thumb is String? ? thumb : this.thumb,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
