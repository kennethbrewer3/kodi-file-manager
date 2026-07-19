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

enum CreditRole implements _i1.SerializableModel {
  actor,
  director,
  writer,
  producer;

  static CreditRole fromJson(int index) {
    switch (index) {
      case 0:
        return actor;
      case 1:
        return director;
      case 2:
        return writer;
      case 3:
        return producer;
      default:
        throw ArgumentError(
            'Value "$index" cannot be converted to "CreditRole"');
    }
  }

  @override
  int toJson() => index;

  @override
  String toString() => name;
}
