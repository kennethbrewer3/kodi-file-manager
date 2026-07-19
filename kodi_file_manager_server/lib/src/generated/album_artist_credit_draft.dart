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

abstract class AlbumArtistCreditDraft
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AlbumArtistCreditDraft._({
    required this.artistName,
    this.musicBrainzArtistId,
    int? sortOrder,
  }) : sortOrder = sortOrder ?? 0;

  factory AlbumArtistCreditDraft({
    required String artistName,
    String? musicBrainzArtistId,
    int? sortOrder,
  }) = _AlbumArtistCreditDraftImpl;

  factory AlbumArtistCreditDraft.fromJson(
      Map<String, dynamic> jsonSerialization) {
    return AlbumArtistCreditDraft(
      artistName: jsonSerialization['artistName'] as String,
      musicBrainzArtistId: jsonSerialization['musicBrainzArtistId'] as String?,
      sortOrder: jsonSerialization['sortOrder'] as int,
    );
  }

  String artistName;

  String? musicBrainzArtistId;

  int sortOrder;

  AlbumArtistCreditDraft copyWith({
    String? artistName,
    String? musicBrainzArtistId,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'artistName': artistName,
      if (musicBrainzArtistId != null)
        'musicBrainzArtistId': musicBrainzArtistId,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'artistName': artistName,
      if (musicBrainzArtistId != null)
        'musicBrainzArtistId': musicBrainzArtistId,
      'sortOrder': sortOrder,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AlbumArtistCreditDraftImpl extends AlbumArtistCreditDraft {
  _AlbumArtistCreditDraftImpl({
    required String artistName,
    String? musicBrainzArtistId,
    int? sortOrder,
  }) : super._(
          artistName: artistName,
          musicBrainzArtistId: musicBrainzArtistId,
          sortOrder: sortOrder,
        );

  @override
  AlbumArtistCreditDraft copyWith({
    String? artistName,
    Object? musicBrainzArtistId = _Undefined,
    int? sortOrder,
  }) {
    return AlbumArtistCreditDraft(
      artistName: artistName ?? this.artistName,
      musicBrainzArtistId: musicBrainzArtistId is String?
          ? musicBrainzArtistId
          : this.musicBrainzArtistId,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
