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

abstract class NfoUpload
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  NfoUpload._({
    required this.fileName,
    required this.content,
  });

  factory NfoUpload({
    required String fileName,
    required String content,
  }) = _NfoUploadImpl;

  factory NfoUpload.fromJson(Map<String, dynamic> jsonSerialization) {
    return NfoUpload(
      fileName: jsonSerialization['fileName'] as String,
      content: jsonSerialization['content'] as String,
    );
  }

  String fileName;

  String content;

  NfoUpload copyWith({
    String? fileName,
    String? content,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'fileName': fileName,
      'content': content,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'fileName': fileName,
      'content': content,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _NfoUploadImpl extends NfoUpload {
  _NfoUploadImpl({
    required String fileName,
    required String content,
  }) : super._(
          fileName: fileName,
          content: content,
        );

  @override
  NfoUpload copyWith({
    String? fileName,
    String? content,
  }) {
    return NfoUpload(
      fileName: fileName ?? this.fileName,
      content: content ?? this.content,
    );
  }
}
