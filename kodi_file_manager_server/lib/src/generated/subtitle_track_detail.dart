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

abstract class SubtitleTrackDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SubtitleTrackDetail._({
    required this.track,
    required this.cues,
  });

  factory SubtitleTrackDetail({
    required _i2.SubtitleTrack track,
    required List<_i2.SubtitleCue> cues,
  }) = _SubtitleTrackDetailImpl;

  factory SubtitleTrackDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubtitleTrackDetail(
      track: _i2.SubtitleTrack.fromJson(
          (jsonSerialization['track'] as Map<String, dynamic>)),
      cues: (jsonSerialization['cues'] as List)
          .map((e) => _i2.SubtitleCue.fromJson((e as Map<String, dynamic>)))
          .toList(),
    );
  }

  _i2.SubtitleTrack track;

  List<_i2.SubtitleCue> cues;

  SubtitleTrackDetail copyWith({
    _i2.SubtitleTrack? track,
    List<_i2.SubtitleCue>? cues,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'track': track.toJson(),
      'cues': cues.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'track': track.toJsonForProtocol(),
      'cues': cues.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SubtitleTrackDetailImpl extends SubtitleTrackDetail {
  _SubtitleTrackDetailImpl({
    required _i2.SubtitleTrack track,
    required List<_i2.SubtitleCue> cues,
  }) : super._(
          track: track,
          cues: cues,
        );

  @override
  SubtitleTrackDetail copyWith({
    _i2.SubtitleTrack? track,
    List<_i2.SubtitleCue>? cues,
  }) {
    return SubtitleTrackDetail(
      track: track ?? this.track.copyWith(),
      cues: cues ?? this.cues.map((e0) => e0.copyWith()).toList(),
    );
  }
}
