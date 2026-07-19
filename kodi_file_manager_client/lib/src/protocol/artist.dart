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

abstract class Artist implements _i1.SerializableModel {
  Artist._({
    this.id,
    required this.name,
    this.sortName,
    this.artistType,
    this.gender,
    this.disambiguation,
    this.genres,
    this.styles,
    this.moods,
    this.yearsActive,
    this.born,
    this.formed,
    this.biography,
    this.died,
    this.disbanded,
    this.musicBrainzArtistId,
    this.nfoPath,
    this.directoryPath,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Artist({
    int? id,
    required String name,
    String? sortName,
    String? artistType,
    String? gender,
    String? disambiguation,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? yearsActive,
    String? born,
    String? formed,
    String? biography,
    String? died,
    String? disbanded,
    String? musicBrainzArtistId,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ArtistImpl;

  factory Artist.fromJson(Map<String, dynamic> jsonSerialization) {
    return Artist(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      sortName: jsonSerialization['sortName'] as String?,
      artistType: jsonSerialization['artistType'] as String?,
      gender: jsonSerialization['gender'] as String?,
      disambiguation: jsonSerialization['disambiguation'] as String?,
      genres: (jsonSerialization['genres'] as List?)
          ?.map((e) => e as String)
          .toList(),
      styles: (jsonSerialization['styles'] as List?)
          ?.map((e) => e as String)
          .toList(),
      moods: (jsonSerialization['moods'] as List?)
          ?.map((e) => e as String)
          .toList(),
      yearsActive: (jsonSerialization['yearsActive'] as List?)
          ?.map((e) => e as String)
          .toList(),
      born: jsonSerialization['born'] as String?,
      formed: jsonSerialization['formed'] as String?,
      biography: jsonSerialization['biography'] as String?,
      died: jsonSerialization['died'] as String?,
      disbanded: jsonSerialization['disbanded'] as String?,
      musicBrainzArtistId: jsonSerialization['musicBrainzArtistId'] as String?,
      nfoPath: jsonSerialization['nfoPath'] as String?,
      directoryPath: jsonSerialization['directoryPath'] as String?,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String? sortName;

  String? artistType;

  String? gender;

  String? disambiguation;

  List<String>? genres;

  List<String>? styles;

  List<String>? moods;

  List<String>? yearsActive;

  String? born;

  String? formed;

  String? biography;

  String? died;

  String? disbanded;

  String? musicBrainzArtistId;

  String? nfoPath;

  String? directoryPath;

  DateTime createdAt;

  DateTime updatedAt;

  Artist copyWith({
    int? id,
    String? name,
    String? sortName,
    String? artistType,
    String? gender,
    String? disambiguation,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? yearsActive,
    String? born,
    String? formed,
    String? biography,
    String? died,
    String? disbanded,
    String? musicBrainzArtistId,
    String? nfoPath,
    String? directoryPath,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (sortName != null) 'sortName': sortName,
      if (artistType != null) 'artistType': artistType,
      if (gender != null) 'gender': gender,
      if (disambiguation != null) 'disambiguation': disambiguation,
      if (genres != null) 'genres': genres?.toJson(),
      if (styles != null) 'styles': styles?.toJson(),
      if (moods != null) 'moods': moods?.toJson(),
      if (yearsActive != null) 'yearsActive': yearsActive?.toJson(),
      if (born != null) 'born': born,
      if (formed != null) 'formed': formed,
      if (biography != null) 'biography': biography,
      if (died != null) 'died': died,
      if (disbanded != null) 'disbanded': disbanded,
      if (musicBrainzArtistId != null)
        'musicBrainzArtistId': musicBrainzArtistId,
      if (nfoPath != null) 'nfoPath': nfoPath,
      if (directoryPath != null) 'directoryPath': directoryPath,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ArtistImpl extends Artist {
  _ArtistImpl({
    int? id,
    required String name,
    String? sortName,
    String? artistType,
    String? gender,
    String? disambiguation,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? yearsActive,
    String? born,
    String? formed,
    String? biography,
    String? died,
    String? disbanded,
    String? musicBrainzArtistId,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          name: name,
          sortName: sortName,
          artistType: artistType,
          gender: gender,
          disambiguation: disambiguation,
          genres: genres,
          styles: styles,
          moods: moods,
          yearsActive: yearsActive,
          born: born,
          formed: formed,
          biography: biography,
          died: died,
          disbanded: disbanded,
          musicBrainzArtistId: musicBrainzArtistId,
          nfoPath: nfoPath,
          directoryPath: directoryPath,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  @override
  Artist copyWith({
    Object? id = _Undefined,
    String? name,
    Object? sortName = _Undefined,
    Object? artistType = _Undefined,
    Object? gender = _Undefined,
    Object? disambiguation = _Undefined,
    Object? genres = _Undefined,
    Object? styles = _Undefined,
    Object? moods = _Undefined,
    Object? yearsActive = _Undefined,
    Object? born = _Undefined,
    Object? formed = _Undefined,
    Object? biography = _Undefined,
    Object? died = _Undefined,
    Object? disbanded = _Undefined,
    Object? musicBrainzArtistId = _Undefined,
    Object? nfoPath = _Undefined,
    Object? directoryPath = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Artist(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      sortName: sortName is String? ? sortName : this.sortName,
      artistType: artistType is String? ? artistType : this.artistType,
      gender: gender is String? ? gender : this.gender,
      disambiguation:
          disambiguation is String? ? disambiguation : this.disambiguation,
      genres: genres is List<String>?
          ? genres
          : this.genres?.map((e0) => e0).toList(),
      styles: styles is List<String>?
          ? styles
          : this.styles?.map((e0) => e0).toList(),
      moods:
          moods is List<String>? ? moods : this.moods?.map((e0) => e0).toList(),
      yearsActive: yearsActive is List<String>?
          ? yearsActive
          : this.yearsActive?.map((e0) => e0).toList(),
      born: born is String? ? born : this.born,
      formed: formed is String? ? formed : this.formed,
      biography: biography is String? ? biography : this.biography,
      died: died is String? ? died : this.died,
      disbanded: disbanded is String? ? disbanded : this.disbanded,
      musicBrainzArtistId: musicBrainzArtistId is String?
          ? musicBrainzArtistId
          : this.musicBrainzArtistId,
      nfoPath: nfoPath is String? ? nfoPath : this.nfoPath,
      directoryPath:
          directoryPath is String? ? directoryPath : this.directoryPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
