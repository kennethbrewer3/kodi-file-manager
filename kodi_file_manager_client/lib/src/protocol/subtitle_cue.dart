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

abstract class SubtitleCue implements _i1.SerializableModel {
  SubtitleCue._({
    this.id,
    required this.trackId,
    required this.index,
    required this.startMs,
    required this.endMs,
    required this.text,
  });

  factory SubtitleCue({
    int? id,
    required int trackId,
    required int index,
    required int startMs,
    required int endMs,
    required String text,
  }) = _SubtitleCueImpl;

  factory SubtitleCue.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubtitleCue(
      id: jsonSerialization['id'] as int?,
      trackId: jsonSerialization['trackId'] as int,
      index: jsonSerialization['index'] as int,
      startMs: jsonSerialization['startMs'] as int,
      endMs: jsonSerialization['endMs'] as int,
      text: jsonSerialization['text'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int trackId;

  int index;

  int startMs;

  int endMs;

  String text;

  SubtitleCue copyWith({
    int? id,
    int? trackId,
    int? index,
    int? startMs,
    int? endMs,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'trackId': trackId,
      'index': index,
      'startMs': startMs,
      'endMs': endMs,
      'text': text,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubtitleCueImpl extends SubtitleCue {
  _SubtitleCueImpl({
    int? id,
    required int trackId,
    required int index,
    required int startMs,
    required int endMs,
    required String text,
  }) : super._(
          id: id,
          trackId: trackId,
          index: index,
          startMs: startMs,
          endMs: endMs,
          text: text,
        );

  @override
  SubtitleCue copyWith({
    Object? id = _Undefined,
    int? trackId,
    int? index,
    int? startMs,
    int? endMs,
    String? text,
  }) {
    return SubtitleCue(
      id: id is int? ? id : this.id,
      trackId: trackId ?? this.trackId,
      index: index ?? this.index,
      startMs: startMs ?? this.startMs,
      endMs: endMs ?? this.endMs,
      text: text ?? this.text,
    );
  }
}
