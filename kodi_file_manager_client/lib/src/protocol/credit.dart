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

abstract class Credit implements _i1.SerializableModel {
  Credit._({
    this.id,
    required this.personId,
    required this.mediaKind,
    required this.mediaId,
    required this.role,
    this.character,
    required this.sortOrder,
    this.thumb,
  });

  factory Credit({
    int? id,
    required int personId,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required _i2.CreditRole role,
    String? character,
    required int sortOrder,
    String? thumb,
  }) = _CreditImpl;

  factory Credit.fromJson(Map<String, dynamic> jsonSerialization) {
    return Credit(
      id: jsonSerialization['id'] as int?,
      personId: jsonSerialization['personId'] as int,
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      role: _i2.CreditRole.fromJson((jsonSerialization['role'] as int)),
      character: jsonSerialization['character'] as String?,
      sortOrder: jsonSerialization['sortOrder'] as int,
      thumb: jsonSerialization['thumb'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int personId;

  _i2.MediaKind mediaKind;

  int mediaId;

  _i2.CreditRole role;

  String? character;

  int sortOrder;

  String? thumb;

  Credit copyWith({
    int? id,
    int? personId,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    _i2.CreditRole? role,
    String? character,
    int? sortOrder,
    String? thumb,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'personId': personId,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'role': role.toJson(),
      if (character != null) 'character': character,
      'sortOrder': sortOrder,
      if (thumb != null) 'thumb': thumb,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CreditImpl extends Credit {
  _CreditImpl({
    int? id,
    required int personId,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required _i2.CreditRole role,
    String? character,
    required int sortOrder,
    String? thumb,
  }) : super._(
          id: id,
          personId: personId,
          mediaKind: mediaKind,
          mediaId: mediaId,
          role: role,
          character: character,
          sortOrder: sortOrder,
          thumb: thumb,
        );

  @override
  Credit copyWith({
    Object? id = _Undefined,
    int? personId,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    _i2.CreditRole? role,
    Object? character = _Undefined,
    int? sortOrder,
    Object? thumb = _Undefined,
  }) {
    return Credit(
      id: id is int? ? id : this.id,
      personId: personId ?? this.personId,
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      role: role ?? this.role,
      character: character is String? ? character : this.character,
      sortOrder: sortOrder ?? this.sortOrder,
      thumb: thumb is String? ? thumb : this.thumb,
    );
  }
}
