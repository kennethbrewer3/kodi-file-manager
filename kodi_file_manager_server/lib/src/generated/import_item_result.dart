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

abstract class ImportItemResult
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ImportItemResult._({
    required this.fileName,
    required this.success,
    this.result,
    this.error,
  });

  factory ImportItemResult({
    required String fileName,
    required bool success,
    _i2.ImportResult? result,
    String? error,
  }) = _ImportItemResultImpl;

  factory ImportItemResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return ImportItemResult(
      fileName: jsonSerialization['fileName'] as String,
      success: jsonSerialization['success'] as bool,
      result: jsonSerialization['result'] == null
          ? null
          : _i2.ImportResult.fromJson(
              (jsonSerialization['result'] as Map<String, dynamic>)),
      error: jsonSerialization['error'] as String?,
    );
  }

  String fileName;

  bool success;

  _i2.ImportResult? result;

  String? error;

  ImportItemResult copyWith({
    String? fileName,
    bool? success,
    _i2.ImportResult? result,
    String? error,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'fileName': fileName,
      'success': success,
      if (result != null) 'result': result?.toJson(),
      if (error != null) 'error': error,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'fileName': fileName,
      'success': success,
      if (result != null) 'result': result?.toJsonForProtocol(),
      if (error != null) 'error': error,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ImportItemResultImpl extends ImportItemResult {
  _ImportItemResultImpl({
    required String fileName,
    required bool success,
    _i2.ImportResult? result,
    String? error,
  }) : super._(
          fileName: fileName,
          success: success,
          result: result,
          error: error,
        );

  @override
  ImportItemResult copyWith({
    String? fileName,
    bool? success,
    Object? result = _Undefined,
    Object? error = _Undefined,
  }) {
    return ImportItemResult(
      fileName: fileName ?? this.fileName,
      success: success ?? this.success,
      result: result is _i2.ImportResult? ? result : this.result?.copyWith(),
      error: error is String? ? error : this.error,
    );
  }
}
