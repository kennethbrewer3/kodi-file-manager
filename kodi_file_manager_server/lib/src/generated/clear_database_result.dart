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

abstract class ClearDatabaseResult
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ClearDatabaseResult._({
    required this.message,
    required this.totalDeleted,
    required this.details,
  });

  factory ClearDatabaseResult({
    required String message,
    required int totalDeleted,
    required List<String> details,
  }) = _ClearDatabaseResultImpl;

  factory ClearDatabaseResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClearDatabaseResult(
      message: jsonSerialization['message'] as String,
      totalDeleted: jsonSerialization['totalDeleted'] as int,
      details: (jsonSerialization['details'] as List)
          .map((e) => e as String)
          .toList(),
    );
  }

  String message;

  int totalDeleted;

  List<String> details;

  ClearDatabaseResult copyWith({
    String? message,
    int? totalDeleted,
    List<String>? details,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'totalDeleted': totalDeleted,
      'details': details.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'message': message,
      'totalDeleted': totalDeleted,
      'details': details.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ClearDatabaseResultImpl extends ClearDatabaseResult {
  _ClearDatabaseResultImpl({
    required String message,
    required int totalDeleted,
    required List<String> details,
  }) : super._(
          message: message,
          totalDeleted: totalDeleted,
          details: details,
        );

  @override
  ClearDatabaseResult copyWith({
    String? message,
    int? totalDeleted,
    List<String>? details,
  }) {
    return ClearDatabaseResult(
      message: message ?? this.message,
      totalDeleted: totalDeleted ?? this.totalDeleted,
      details: details ?? this.details.map((e0) => e0).toList(),
    );
  }
}
