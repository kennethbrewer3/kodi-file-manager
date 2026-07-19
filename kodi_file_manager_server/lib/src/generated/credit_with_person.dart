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

abstract class CreditWithPerson
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  CreditWithPerson._({
    required this.credit,
    required this.person,
  });

  factory CreditWithPerson({
    required _i2.Credit credit,
    required _i2.Person person,
  }) = _CreditWithPersonImpl;

  factory CreditWithPerson.fromJson(Map<String, dynamic> jsonSerialization) {
    return CreditWithPerson(
      credit: _i2.Credit.fromJson(
          (jsonSerialization['credit'] as Map<String, dynamic>)),
      person: _i2.Person.fromJson(
          (jsonSerialization['person'] as Map<String, dynamic>)),
    );
  }

  _i2.Credit credit;

  _i2.Person person;

  CreditWithPerson copyWith({
    _i2.Credit? credit,
    _i2.Person? person,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'credit': credit.toJson(),
      'person': person.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'credit': credit.toJsonForProtocol(),
      'person': person.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _CreditWithPersonImpl extends CreditWithPerson {
  _CreditWithPersonImpl({
    required _i2.Credit credit,
    required _i2.Person person,
  }) : super._(
          credit: credit,
          person: person,
        );

  @override
  CreditWithPerson copyWith({
    _i2.Credit? credit,
    _i2.Person? person,
  }) {
    return CreditWithPerson(
      credit: credit ?? this.credit.copyWith(),
      person: person ?? this.person.copyWith(),
    );
  }
}
