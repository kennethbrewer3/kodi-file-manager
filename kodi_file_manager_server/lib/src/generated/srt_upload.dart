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

abstract class SrtUpload
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SrtUpload._({
    required this.fileName,
    required this.content,
  });

  factory SrtUpload({
    required String fileName,
    required String content,
  }) = _SrtUploadImpl;

  factory SrtUpload.fromJson(Map<String, dynamic> jsonSerialization) {
    return SrtUpload(
      fileName: jsonSerialization['fileName'] as String,
      content: jsonSerialization['content'] as String,
    );
  }

  String fileName;

  String content;

  SrtUpload copyWith({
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

class _SrtUploadImpl extends SrtUpload {
  _SrtUploadImpl({
    required String fileName,
    required String content,
  }) : super._(
          fileName: fileName,
          content: content,
        );

  @override
  SrtUpload copyWith({
    String? fileName,
    String? content,
  }) {
    return SrtUpload(
      fileName: fileName ?? this.fileName,
      content: content ?? this.content,
    );
  }
}
