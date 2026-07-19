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

abstract class CreditDraft
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  CreditDraft._({
    this.personId,
    required this.personName,
    required this.role,
    this.character,
    int? sortOrder,
  }) : sortOrder = sortOrder ?? 0;

  factory CreditDraft({
    int? personId,
    required String personName,
    required _i2.CreditRole role,
    String? character,
    int? sortOrder,
  }) = _CreditDraftImpl;

  factory CreditDraft.fromJson(Map<String, dynamic> jsonSerialization) {
    return CreditDraft(
      personId: jsonSerialization['personId'] as int?,
      personName: jsonSerialization['personName'] as String,
      role: _i2.CreditRole.fromJson((jsonSerialization['role'] as int)),
      character: jsonSerialization['character'] as String?,
      sortOrder: jsonSerialization['sortOrder'] as int,
    );
  }

  int? personId;

  String personName;

  _i2.CreditRole role;

  String? character;

  int sortOrder;

  CreditDraft copyWith({
    int? personId,
    String? personName,
    _i2.CreditRole? role,
    String? character,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (personId != null) 'personId': personId,
      'personName': personName,
      'role': role.toJson(),
      if (character != null) 'character': character,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (personId != null) 'personId': personId,
      'personName': personName,
      'role': role.toJson(),
      if (character != null) 'character': character,
      'sortOrder': sortOrder,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CreditDraftImpl extends CreditDraft {
  _CreditDraftImpl({
    int? personId,
    required String personName,
    required _i2.CreditRole role,
    String? character,
    int? sortOrder,
  }) : super._(
          personId: personId,
          personName: personName,
          role: role,
          character: character,
          sortOrder: sortOrder,
        );

  @override
  CreditDraft copyWith({
    Object? personId = _Undefined,
    String? personName,
    _i2.CreditRole? role,
    Object? character = _Undefined,
    int? sortOrder,
  }) {
    return CreditDraft(
      personId: personId is int? ? personId : this.personId,
      personName: personName ?? this.personName,
      role: role ?? this.role,
      character: character is String? ? character : this.character,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
