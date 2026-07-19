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

abstract class PersonCreditSummary
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  PersonCreditSummary._({
    required this.mediaKind,
    required this.mediaId,
    required this.mediaTitle,
    required this.role,
    this.character,
  });

  factory PersonCreditSummary({
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String mediaTitle,
    required _i2.CreditRole role,
    String? character,
  }) = _PersonCreditSummaryImpl;

  factory PersonCreditSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return PersonCreditSummary(
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      mediaTitle: jsonSerialization['mediaTitle'] as String,
      role: _i2.CreditRole.fromJson((jsonSerialization['role'] as int)),
      character: jsonSerialization['character'] as String?,
    );
  }

  _i2.MediaKind mediaKind;

  int mediaId;

  String mediaTitle;

  _i2.CreditRole role;

  String? character;

  PersonCreditSummary copyWith({
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? mediaTitle,
    _i2.CreditRole? role,
    String? character,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'mediaTitle': mediaTitle,
      'role': role.toJson(),
      if (character != null) 'character': character,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'mediaTitle': mediaTitle,
      'role': role.toJson(),
      if (character != null) 'character': character,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PersonCreditSummaryImpl extends PersonCreditSummary {
  _PersonCreditSummaryImpl({
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String mediaTitle,
    required _i2.CreditRole role,
    String? character,
  }) : super._(
          mediaKind: mediaKind,
          mediaId: mediaId,
          mediaTitle: mediaTitle,
          role: role,
          character: character,
        );

  @override
  PersonCreditSummary copyWith({
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? mediaTitle,
    _i2.CreditRole? role,
    Object? character = _Undefined,
  }) {
    return PersonCreditSummary(
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      mediaTitle: mediaTitle ?? this.mediaTitle,
      role: role ?? this.role,
      character: character is String? ? character : this.character,
    );
  }
}
