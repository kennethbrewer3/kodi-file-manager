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

abstract class AlbumArtistCredit implements _i1.SerializableModel {
  AlbumArtistCredit._({
    this.id,
    required this.albumId,
    required this.artistName,
    this.musicBrainzArtistId,
    int? sortOrder,
  }) : sortOrder = sortOrder ?? 0;

  factory AlbumArtistCredit({
    int? id,
    required int albumId,
    required String artistName,
    String? musicBrainzArtistId,
    int? sortOrder,
  }) = _AlbumArtistCreditImpl;

  factory AlbumArtistCredit.fromJson(Map<String, dynamic> jsonSerialization) {
    return AlbumArtistCredit(
      id: jsonSerialization['id'] as int?,
      albumId: jsonSerialization['albumId'] as int,
      artistName: jsonSerialization['artistName'] as String,
      musicBrainzArtistId: jsonSerialization['musicBrainzArtistId'] as String?,
      sortOrder: jsonSerialization['sortOrder'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int albumId;

  String artistName;

  String? musicBrainzArtistId;

  int sortOrder;

  AlbumArtistCredit copyWith({
    int? id,
    int? albumId,
    String? artistName,
    String? musicBrainzArtistId,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'albumId': albumId,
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

class _AlbumArtistCreditImpl extends AlbumArtistCredit {
  _AlbumArtistCreditImpl({
    int? id,
    required int albumId,
    required String artistName,
    String? musicBrainzArtistId,
    int? sortOrder,
  }) : super._(
          id: id,
          albumId: albumId,
          artistName: artistName,
          musicBrainzArtistId: musicBrainzArtistId,
          sortOrder: sortOrder,
        );

  @override
  AlbumArtistCredit copyWith({
    Object? id = _Undefined,
    int? albumId,
    String? artistName,
    Object? musicBrainzArtistId = _Undefined,
    int? sortOrder,
  }) {
    return AlbumArtistCredit(
      id: id is int? ? id : this.id,
      albumId: albumId ?? this.albumId,
      artistName: artistName ?? this.artistName,
      musicBrainzArtistId: musicBrainzArtistId is String?
          ? musicBrainzArtistId
          : this.musicBrainzArtistId,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
