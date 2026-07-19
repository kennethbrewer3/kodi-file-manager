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

abstract class ImportResult
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ImportResult._({
    required this.mediaKind,
    required this.mediaId,
    required this.nfoPath,
    required this.title,
    required this.created,
  });

  factory ImportResult({
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String nfoPath,
    required String title,
    required bool created,
  }) = _ImportResultImpl;

  factory ImportResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return ImportResult(
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      nfoPath: jsonSerialization['nfoPath'] as String,
      title: jsonSerialization['title'] as String,
      created: jsonSerialization['created'] as bool,
    );
  }

  _i2.MediaKind mediaKind;

  int mediaId;

  String nfoPath;

  String title;

  bool created;

  ImportResult copyWith({
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? nfoPath,
    String? title,
    bool? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'nfoPath': nfoPath,
      'title': title,
      'created': created,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'nfoPath': nfoPath,
      'title': title,
      'created': created,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ImportResultImpl extends ImportResult {
  _ImportResultImpl({
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String nfoPath,
    required String title,
    required bool created,
  }) : super._(
          mediaKind: mediaKind,
          mediaId: mediaId,
          nfoPath: nfoPath,
          title: title,
          created: created,
        );

  @override
  ImportResult copyWith({
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? nfoPath,
    String? title,
    bool? created,
  }) {
    return ImportResult(
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      nfoPath: nfoPath ?? this.nfoPath,
      title: title ?? this.title,
      created: created ?? this.created,
    );
  }
}
