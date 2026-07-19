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

abstract class AlbumDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AlbumDetail._({
    required this.album,
    required this.artistCredits,
    required this.artwork,
    required this.externalIds,
    this.nfoSnapshot,
  });

  factory AlbumDetail({
    required _i2.Album album,
    required List<_i2.AlbumArtistCredit> artistCredits,
    required List<_i2.Artwork> artwork,
    required List<_i2.ExternalId> externalIds,
    _i2.NfoSnapshot? nfoSnapshot,
  }) = _AlbumDetailImpl;

  factory AlbumDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return AlbumDetail(
      album: _i2.Album.fromJson(
          (jsonSerialization['album'] as Map<String, dynamic>)),
      artistCredits: (jsonSerialization['artistCredits'] as List)
          .map((e) =>
              _i2.AlbumArtistCredit.fromJson((e as Map<String, dynamic>)))
          .toList(),
      artwork: (jsonSerialization['artwork'] as List)
          .map((e) => _i2.Artwork.fromJson((e as Map<String, dynamic>)))
          .toList(),
      externalIds: (jsonSerialization['externalIds'] as List)
          .map((e) => _i2.ExternalId.fromJson((e as Map<String, dynamic>)))
          .toList(),
      nfoSnapshot: jsonSerialization['nfoSnapshot'] == null
          ? null
          : _i2.NfoSnapshot.fromJson(
              (jsonSerialization['nfoSnapshot'] as Map<String, dynamic>)),
    );
  }

  _i2.Album album;

  List<_i2.AlbumArtistCredit> artistCredits;

  List<_i2.Artwork> artwork;

  List<_i2.ExternalId> externalIds;

  _i2.NfoSnapshot? nfoSnapshot;

  AlbumDetail copyWith({
    _i2.Album? album,
    List<_i2.AlbumArtistCredit>? artistCredits,
    List<_i2.Artwork>? artwork,
    List<_i2.ExternalId>? externalIds,
    _i2.NfoSnapshot? nfoSnapshot,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'album': album.toJson(),
      'artistCredits': artistCredits.toJson(valueToJson: (v) => v.toJson()),
      'artwork': artwork.toJson(valueToJson: (v) => v.toJson()),
      'externalIds': externalIds.toJson(valueToJson: (v) => v.toJson()),
      if (nfoSnapshot != null) 'nfoSnapshot': nfoSnapshot?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'album': album.toJsonForProtocol(),
      'artistCredits':
          artistCredits.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'artwork': artwork.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'externalIds':
          externalIds.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (nfoSnapshot != null) 'nfoSnapshot': nfoSnapshot?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AlbumDetailImpl extends AlbumDetail {
  _AlbumDetailImpl({
    required _i2.Album album,
    required List<_i2.AlbumArtistCredit> artistCredits,
    required List<_i2.Artwork> artwork,
    required List<_i2.ExternalId> externalIds,
    _i2.NfoSnapshot? nfoSnapshot,
  }) : super._(
          album: album,
          artistCredits: artistCredits,
          artwork: artwork,
          externalIds: externalIds,
          nfoSnapshot: nfoSnapshot,
        );

  @override
  AlbumDetail copyWith({
    _i2.Album? album,
    List<_i2.AlbumArtistCredit>? artistCredits,
    List<_i2.Artwork>? artwork,
    List<_i2.ExternalId>? externalIds,
    Object? nfoSnapshot = _Undefined,
  }) {
    return AlbumDetail(
      album: album ?? this.album.copyWith(),
      artistCredits: artistCredits ??
          this.artistCredits.map((e0) => e0.copyWith()).toList(),
      artwork: artwork ?? this.artwork.map((e0) => e0.copyWith()).toList(),
      externalIds:
          externalIds ?? this.externalIds.map((e0) => e0.copyWith()).toList(),
      nfoSnapshot: nfoSnapshot is _i2.NfoSnapshot?
          ? nfoSnapshot
          : this.nfoSnapshot?.copyWith(),
    );
  }
}
