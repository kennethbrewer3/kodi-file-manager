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

abstract class ArtistDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ArtistDetail._({
    required this.artist,
    required this.artwork,
    required this.externalIds,
    this.nfoSnapshot,
  });

  factory ArtistDetail({
    required _i2.Artist artist,
    required List<_i2.Artwork> artwork,
    required List<_i2.ExternalId> externalIds,
    _i2.NfoSnapshot? nfoSnapshot,
  }) = _ArtistDetailImpl;

  factory ArtistDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return ArtistDetail(
      artist: _i2.Artist.fromJson(
          (jsonSerialization['artist'] as Map<String, dynamic>)),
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

  _i2.Artist artist;

  List<_i2.Artwork> artwork;

  List<_i2.ExternalId> externalIds;

  _i2.NfoSnapshot? nfoSnapshot;

  ArtistDetail copyWith({
    _i2.Artist? artist,
    List<_i2.Artwork>? artwork,
    List<_i2.ExternalId>? externalIds,
    _i2.NfoSnapshot? nfoSnapshot,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'artist': artist.toJson(),
      'artwork': artwork.toJson(valueToJson: (v) => v.toJson()),
      'externalIds': externalIds.toJson(valueToJson: (v) => v.toJson()),
      if (nfoSnapshot != null) 'nfoSnapshot': nfoSnapshot?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'artist': artist.toJsonForProtocol(),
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

class _ArtistDetailImpl extends ArtistDetail {
  _ArtistDetailImpl({
    required _i2.Artist artist,
    required List<_i2.Artwork> artwork,
    required List<_i2.ExternalId> externalIds,
    _i2.NfoSnapshot? nfoSnapshot,
  }) : super._(
          artist: artist,
          artwork: artwork,
          externalIds: externalIds,
          nfoSnapshot: nfoSnapshot,
        );

  @override
  ArtistDetail copyWith({
    _i2.Artist? artist,
    List<_i2.Artwork>? artwork,
    List<_i2.ExternalId>? externalIds,
    Object? nfoSnapshot = _Undefined,
  }) {
    return ArtistDetail(
      artist: artist ?? this.artist.copyWith(),
      artwork: artwork ?? this.artwork.map((e0) => e0.copyWith()).toList(),
      externalIds:
          externalIds ?? this.externalIds.map((e0) => e0.copyWith()).toList(),
      nfoSnapshot: nfoSnapshot is _i2.NfoSnapshot?
          ? nfoSnapshot
          : this.nfoSnapshot?.copyWith(),
    );
  }
}
