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

abstract class AppException
    implements
        _i1.SerializableException,
        _i1.SerializableModel,
        _i1.ProtocolSerialization {
  AppException._({
    required this.message,
    this.details,
  });

  factory AppException({
    required String message,
    String? details,
  }) = _AppExceptionImpl;

  factory AppException.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppException(
      message: jsonSerialization['message'] as String,
      details: jsonSerialization['details'] as String?,
    );
  }

  String message;

  String? details;

  AppException copyWith({
    String? message,
    String? details,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'message': message,
      if (details != null) 'details': details,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'message': message,
      if (details != null) 'details': details,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppExceptionImpl extends AppException {
  _AppExceptionImpl({
    required String message,
    String? details,
  }) : super._(
          message: message,
          details: details,
        );

  @override
  AppException copyWith({
    String? message,
    Object? details = _Undefined,
  }) {
    return AppException(
      message: message ?? this.message,
      details: details is String? ? details : this.details,
    );
  }
}
