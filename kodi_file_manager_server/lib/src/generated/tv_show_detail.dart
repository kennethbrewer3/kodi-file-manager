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

abstract class TvShowDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  TvShowDetail._({
    required this.tvShow,
    required this.ratings,
    required this.artwork,
    required this.externalIds,
    required this.namedSeasons,
    required this.credits,
    this.nfoSnapshot,
  });

  factory TvShowDetail({
    required _i2.TvShow tvShow,
    required List<_i2.Rating> ratings,
    required List<_i2.Artwork> artwork,
    required List<_i2.ExternalId> externalIds,
    required List<_i2.NamedSeason> namedSeasons,
    required List<_i2.CreditWithPerson> credits,
    _i2.NfoSnapshot? nfoSnapshot,
  }) = _TvShowDetailImpl;

  factory TvShowDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return TvShowDetail(
      tvShow: _i2.TvShow.fromJson(
          (jsonSerialization['tvShow'] as Map<String, dynamic>)),
      ratings: (jsonSerialization['ratings'] as List)
          .map((e) => _i2.Rating.fromJson((e as Map<String, dynamic>)))
          .toList(),
      artwork: (jsonSerialization['artwork'] as List)
          .map((e) => _i2.Artwork.fromJson((e as Map<String, dynamic>)))
          .toList(),
      externalIds: (jsonSerialization['externalIds'] as List)
          .map((e) => _i2.ExternalId.fromJson((e as Map<String, dynamic>)))
          .toList(),
      namedSeasons: (jsonSerialization['namedSeasons'] as List)
          .map((e) => _i2.NamedSeason.fromJson((e as Map<String, dynamic>)))
          .toList(),
      credits: (jsonSerialization['credits'] as List)
          .map(
              (e) => _i2.CreditWithPerson.fromJson((e as Map<String, dynamic>)))
          .toList(),
      nfoSnapshot: jsonSerialization['nfoSnapshot'] == null
          ? null
          : _i2.NfoSnapshot.fromJson(
              (jsonSerialization['nfoSnapshot'] as Map<String, dynamic>)),
    );
  }

  _i2.TvShow tvShow;

  List<_i2.Rating> ratings;

  List<_i2.Artwork> artwork;

  List<_i2.ExternalId> externalIds;

  List<_i2.NamedSeason> namedSeasons;

  List<_i2.CreditWithPerson> credits;

  _i2.NfoSnapshot? nfoSnapshot;

  TvShowDetail copyWith({
    _i2.TvShow? tvShow,
    List<_i2.Rating>? ratings,
    List<_i2.Artwork>? artwork,
    List<_i2.ExternalId>? externalIds,
    List<_i2.NamedSeason>? namedSeasons,
    List<_i2.CreditWithPerson>? credits,
    _i2.NfoSnapshot? nfoSnapshot,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'tvShow': tvShow.toJson(),
      'ratings': ratings.toJson(valueToJson: (v) => v.toJson()),
      'artwork': artwork.toJson(valueToJson: (v) => v.toJson()),
      'externalIds': externalIds.toJson(valueToJson: (v) => v.toJson()),
      'namedSeasons': namedSeasons.toJson(valueToJson: (v) => v.toJson()),
      'credits': credits.toJson(valueToJson: (v) => v.toJson()),
      if (nfoSnapshot != null) 'nfoSnapshot': nfoSnapshot?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'tvShow': tvShow.toJsonForProtocol(),
      'ratings': ratings.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'artwork': artwork.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'externalIds':
          externalIds.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'namedSeasons':
          namedSeasons.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'credits': credits.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (nfoSnapshot != null) 'nfoSnapshot': nfoSnapshot?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TvShowDetailImpl extends TvShowDetail {
  _TvShowDetailImpl({
    required _i2.TvShow tvShow,
    required List<_i2.Rating> ratings,
    required List<_i2.Artwork> artwork,
    required List<_i2.ExternalId> externalIds,
    required List<_i2.NamedSeason> namedSeasons,
    required List<_i2.CreditWithPerson> credits,
    _i2.NfoSnapshot? nfoSnapshot,
  }) : super._(
          tvShow: tvShow,
          ratings: ratings,
          artwork: artwork,
          externalIds: externalIds,
          namedSeasons: namedSeasons,
          credits: credits,
          nfoSnapshot: nfoSnapshot,
        );

  @override
  TvShowDetail copyWith({
    _i2.TvShow? tvShow,
    List<_i2.Rating>? ratings,
    List<_i2.Artwork>? artwork,
    List<_i2.ExternalId>? externalIds,
    List<_i2.NamedSeason>? namedSeasons,
    List<_i2.CreditWithPerson>? credits,
    Object? nfoSnapshot = _Undefined,
  }) {
    return TvShowDetail(
      tvShow: tvShow ?? this.tvShow.copyWith(),
      ratings: ratings ?? this.ratings.map((e0) => e0.copyWith()).toList(),
      artwork: artwork ?? this.artwork.map((e0) => e0.copyWith()).toList(),
      externalIds:
          externalIds ?? this.externalIds.map((e0) => e0.copyWith()).toList(),
      namedSeasons:
          namedSeasons ?? this.namedSeasons.map((e0) => e0.copyWith()).toList(),
      credits: credits ?? this.credits.map((e0) => e0.copyWith()).toList(),
      nfoSnapshot: nfoSnapshot is _i2.NfoSnapshot?
          ? nfoSnapshot
          : this.nfoSnapshot?.copyWith(),
    );
  }
}
