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

abstract class SubtitleTrack implements _i1.SerializableModel {
  SubtitleTrack._({
    this.id,
    this.episodeId,
    this.movieId,
    this.language,
    required this.filePath,
    this.encoding,
    required this.importedAt,
    required this.updatedAt,
  });

  factory SubtitleTrack({
    int? id,
    int? episodeId,
    int? movieId,
    String? language,
    required String filePath,
    String? encoding,
    required DateTime importedAt,
    required DateTime updatedAt,
  }) = _SubtitleTrackImpl;

  factory SubtitleTrack.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubtitleTrack(
      id: jsonSerialization['id'] as int?,
      episodeId: jsonSerialization['episodeId'] as int?,
      movieId: jsonSerialization['movieId'] as int?,
      language: jsonSerialization['language'] as String?,
      filePath: jsonSerialization['filePath'] as String,
      encoding: jsonSerialization['encoding'] as String?,
      importedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['importedAt']),
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? episodeId;

  int? movieId;

  String? language;

  String filePath;

  String? encoding;

  DateTime importedAt;

  DateTime updatedAt;

  SubtitleTrack copyWith({
    int? id,
    int? episodeId,
    int? movieId,
    String? language,
    String? filePath,
    String? encoding,
    DateTime? importedAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (episodeId != null) 'episodeId': episodeId,
      if (movieId != null) 'movieId': movieId,
      if (language != null) 'language': language,
      'filePath': filePath,
      if (encoding != null) 'encoding': encoding,
      'importedAt': importedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubtitleTrackImpl extends SubtitleTrack {
  _SubtitleTrackImpl({
    int? id,
    int? episodeId,
    int? movieId,
    String? language,
    required String filePath,
    String? encoding,
    required DateTime importedAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          episodeId: episodeId,
          movieId: movieId,
          language: language,
          filePath: filePath,
          encoding: encoding,
          importedAt: importedAt,
          updatedAt: updatedAt,
        );

  @override
  SubtitleTrack copyWith({
    Object? id = _Undefined,
    Object? episodeId = _Undefined,
    Object? movieId = _Undefined,
    Object? language = _Undefined,
    String? filePath,
    Object? encoding = _Undefined,
    DateTime? importedAt,
    DateTime? updatedAt,
  }) {
    return SubtitleTrack(
      id: id is int? ? id : this.id,
      episodeId: episodeId is int? ? episodeId : this.episodeId,
      movieId: movieId is int? ? movieId : this.movieId,
      language: language is String? ? language : this.language,
      filePath: filePath ?? this.filePath,
      encoding: encoding is String? ? encoding : this.encoding,
      importedAt: importedAt ?? this.importedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
