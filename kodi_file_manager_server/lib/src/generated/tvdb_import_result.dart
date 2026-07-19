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

abstract class TvdbImportResult
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  TvdbImportResult._({
    required this.mediaKind,
    required this.mediaId,
    required this.title,
    required this.created,
    required this.nfoPath,
    required this.episodeCount,
    required this.message,
  });

  factory TvdbImportResult({
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String title,
    required bool created,
    required String nfoPath,
    required int episodeCount,
    required String message,
  }) = _TvdbImportResultImpl;

  factory TvdbImportResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return TvdbImportResult(
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      title: jsonSerialization['title'] as String,
      created: jsonSerialization['created'] as bool,
      nfoPath: jsonSerialization['nfoPath'] as String,
      episodeCount: jsonSerialization['episodeCount'] as int,
      message: jsonSerialization['message'] as String,
    );
  }

  _i2.MediaKind mediaKind;

  int mediaId;

  String title;

  bool created;

  String nfoPath;

  int episodeCount;

  String message;

  TvdbImportResult copyWith({
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? title,
    bool? created,
    String? nfoPath,
    int? episodeCount,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'title': title,
      'created': created,
      'nfoPath': nfoPath,
      'episodeCount': episodeCount,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'title': title,
      'created': created,
      'nfoPath': nfoPath,
      'episodeCount': episodeCount,
      'message': message,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _TvdbImportResultImpl extends TvdbImportResult {
  _TvdbImportResultImpl({
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String title,
    required bool created,
    required String nfoPath,
    required int episodeCount,
    required String message,
  }) : super._(
          mediaKind: mediaKind,
          mediaId: mediaId,
          title: title,
          created: created,
          nfoPath: nfoPath,
          episodeCount: episodeCount,
          message: message,
        );

  @override
  TvdbImportResult copyWith({
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? title,
    bool? created,
    String? nfoPath,
    int? episodeCount,
    String? message,
  }) {
    return TvdbImportResult(
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      title: title ?? this.title,
      created: created ?? this.created,
      nfoPath: nfoPath ?? this.nfoPath,
      episodeCount: episodeCount ?? this.episodeCount,
      message: message ?? this.message,
    );
  }
}
