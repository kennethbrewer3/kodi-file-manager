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

abstract class ImportBatchResult
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ImportBatchResult._({
    required this.items,
    required this.successCount,
    required this.failureCount,
  });

  factory ImportBatchResult({
    required List<_i2.ImportItemResult> items,
    required int successCount,
    required int failureCount,
  }) = _ImportBatchResultImpl;

  factory ImportBatchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return ImportBatchResult(
      items: (jsonSerialization['items'] as List)
          .map(
              (e) => _i2.ImportItemResult.fromJson((e as Map<String, dynamic>)))
          .toList(),
      successCount: jsonSerialization['successCount'] as int,
      failureCount: jsonSerialization['failureCount'] as int,
    );
  }

  List<_i2.ImportItemResult> items;

  int successCount;

  int failureCount;

  ImportBatchResult copyWith({
    List<_i2.ImportItemResult>? items,
    int? successCount,
    int? failureCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'successCount': successCount,
      'failureCount': failureCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'successCount': successCount,
      'failureCount': failureCount,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ImportBatchResultImpl extends ImportBatchResult {
  _ImportBatchResultImpl({
    required List<_i2.ImportItemResult> items,
    required int successCount,
    required int failureCount,
  }) : super._(
          items: items,
          successCount: successCount,
          failureCount: failureCount,
        );

  @override
  ImportBatchResult copyWith({
    List<_i2.ImportItemResult>? items,
    int? successCount,
    int? failureCount,
  }) {
    return ImportBatchResult(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      successCount: successCount ?? this.successCount,
      failureCount: failureCount ?? this.failureCount,
    );
  }
}
