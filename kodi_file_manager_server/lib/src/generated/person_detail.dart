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

abstract class PersonDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  PersonDetail._({
    required this.person,
    required this.credits,
    required this.hasLocalImage,
  });

  factory PersonDetail({
    required _i2.Person person,
    required List<_i2.PersonCreditSummary> credits,
    required bool hasLocalImage,
  }) = _PersonDetailImpl;

  factory PersonDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return PersonDetail(
      person: _i2.Person.fromJson(
          (jsonSerialization['person'] as Map<String, dynamic>)),
      credits: (jsonSerialization['credits'] as List)
          .map((e) =>
              _i2.PersonCreditSummary.fromJson((e as Map<String, dynamic>)))
          .toList(),
      hasLocalImage: jsonSerialization['hasLocalImage'] as bool,
    );
  }

  _i2.Person person;

  List<_i2.PersonCreditSummary> credits;

  bool hasLocalImage;

  PersonDetail copyWith({
    _i2.Person? person,
    List<_i2.PersonCreditSummary>? credits,
    bool? hasLocalImage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'person': person.toJson(),
      'credits': credits.toJson(valueToJson: (v) => v.toJson()),
      'hasLocalImage': hasLocalImage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'person': person.toJsonForProtocol(),
      'credits': credits.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'hasLocalImage': hasLocalImage,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _PersonDetailImpl extends PersonDetail {
  _PersonDetailImpl({
    required _i2.Person person,
    required List<_i2.PersonCreditSummary> credits,
    required bool hasLocalImage,
  }) : super._(
          person: person,
          credits: credits,
          hasLocalImage: hasLocalImage,
        );

  @override
  PersonDetail copyWith({
    _i2.Person? person,
    List<_i2.PersonCreditSummary>? credits,
    bool? hasLocalImage,
  }) {
    return PersonDetail(
      person: person ?? this.person.copyWith(),
      credits: credits ?? this.credits.map((e0) => e0.copyWith()).toList(),
      hasLocalImage: hasLocalImage ?? this.hasLocalImage,
    );
  }
}
