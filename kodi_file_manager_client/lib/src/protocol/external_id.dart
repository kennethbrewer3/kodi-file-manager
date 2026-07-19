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

abstract class ExternalId implements _i1.SerializableModel {
  ExternalId._({
    this.id,
    required this.mediaKind,
    required this.mediaId,
    required this.type,
    required this.value,
    bool? isDefault,
  }) : isDefault = isDefault ?? false;

  factory ExternalId({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String type,
    required String value,
    bool? isDefault,
  }) = _ExternalIdImpl;

  factory ExternalId.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExternalId(
      id: jsonSerialization['id'] as int?,
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      type: jsonSerialization['type'] as String,
      value: jsonSerialization['value'] as String,
      isDefault: jsonSerialization['isDefault'] as bool,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _i2.MediaKind mediaKind;

  int mediaId;

  String type;

  String value;

  bool isDefault;

  ExternalId copyWith({
    int? id,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? type,
    String? value,
    bool? isDefault,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'type': type,
      'value': value,
      'isDefault': isDefault,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExternalIdImpl extends ExternalId {
  _ExternalIdImpl({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String type,
    required String value,
    bool? isDefault,
  }) : super._(
          id: id,
          mediaKind: mediaKind,
          mediaId: mediaId,
          type: type,
          value: value,
          isDefault: isDefault,
        );

  @override
  ExternalId copyWith({
    Object? id = _Undefined,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? type,
    String? value,
    bool? isDefault,
  }) {
    return ExternalId(
      id: id is int? ? id : this.id,
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      type: type ?? this.type,
      value: value ?? this.value,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
