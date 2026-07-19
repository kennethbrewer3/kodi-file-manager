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

abstract class Album implements _i1.SerializableModel {
  Album._({
    this.id,
    required this.title,
    this.genres,
    this.styles,
    this.moods,
    this.themes,
    bool? compilation,
    bool? boxset,
    this.review,
    this.albumType,
    this.releaseDate,
    this.label,
    this.rating,
    this.ratingMax,
    this.userrating,
    this.userratingMax,
    this.votes,
    this.year,
    this.musicBrainzAlbumId,
    this.nfoPath,
    this.directoryPath,
    required this.createdAt,
    required this.updatedAt,
  })  : compilation = compilation ?? false,
        boxset = boxset ?? false;

  factory Album({
    int? id,
    required String title,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? themes,
    bool? compilation,
    bool? boxset,
    String? review,
    String? albumType,
    DateTime? releaseDate,
    String? label,
    double? rating,
    double? ratingMax,
    double? userrating,
    double? userratingMax,
    int? votes,
    int? year,
    String? musicBrainzAlbumId,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AlbumImpl;

  factory Album.fromJson(Map<String, dynamic> jsonSerialization) {
    return Album(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      genres: (jsonSerialization['genres'] as List?)
          ?.map((e) => e as String)
          .toList(),
      styles: (jsonSerialization['styles'] as List?)
          ?.map((e) => e as String)
          .toList(),
      moods: (jsonSerialization['moods'] as List?)
          ?.map((e) => e as String)
          .toList(),
      themes: (jsonSerialization['themes'] as List?)
          ?.map((e) => e as String)
          .toList(),
      compilation: jsonSerialization['compilation'] as bool,
      boxset: jsonSerialization['boxset'] as bool,
      review: jsonSerialization['review'] as String?,
      albumType: jsonSerialization['albumType'] as String?,
      releaseDate: jsonSerialization['releaseDate'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['releaseDate']),
      label: jsonSerialization['label'] as String?,
      rating: (jsonSerialization['rating'] as num?)?.toDouble(),
      ratingMax: (jsonSerialization['ratingMax'] as num?)?.toDouble(),
      userrating: (jsonSerialization['userrating'] as num?)?.toDouble(),
      userratingMax: (jsonSerialization['userratingMax'] as num?)?.toDouble(),
      votes: jsonSerialization['votes'] as int?,
      year: jsonSerialization['year'] as int?,
      musicBrainzAlbumId: jsonSerialization['musicBrainzAlbumId'] as String?,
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

  String title;

  List<String>? genres;

  List<String>? styles;

  List<String>? moods;

  List<String>? themes;

  bool compilation;

  bool boxset;

  String? review;

  String? albumType;

  DateTime? releaseDate;

  String? label;

  double? rating;

  double? ratingMax;

  double? userrating;

  double? userratingMax;

  int? votes;

  int? year;

  String? musicBrainzAlbumId;

  String? nfoPath;

  String? directoryPath;

  DateTime createdAt;

  DateTime updatedAt;

  Album copyWith({
    int? id,
    String? title,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? themes,
    bool? compilation,
    bool? boxset,
    String? review,
    String? albumType,
    DateTime? releaseDate,
    String? label,
    double? rating,
    double? ratingMax,
    double? userrating,
    double? userratingMax,
    int? votes,
    int? year,
    String? musicBrainzAlbumId,
    String? nfoPath,
    String? directoryPath,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      if (genres != null) 'genres': genres?.toJson(),
      if (styles != null) 'styles': styles?.toJson(),
      if (moods != null) 'moods': moods?.toJson(),
      if (themes != null) 'themes': themes?.toJson(),
      'compilation': compilation,
      'boxset': boxset,
      if (review != null) 'review': review,
      if (albumType != null) 'albumType': albumType,
      if (releaseDate != null) 'releaseDate': releaseDate?.toJson(),
      if (label != null) 'label': label,
      if (rating != null) 'rating': rating,
      if (ratingMax != null) 'ratingMax': ratingMax,
      if (userrating != null) 'userrating': userrating,
      if (userratingMax != null) 'userratingMax': userratingMax,
      if (votes != null) 'votes': votes,
      if (year != null) 'year': year,
      if (musicBrainzAlbumId != null) 'musicBrainzAlbumId': musicBrainzAlbumId,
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

class _AlbumImpl extends Album {
  _AlbumImpl({
    int? id,
    required String title,
    List<String>? genres,
    List<String>? styles,
    List<String>? moods,
    List<String>? themes,
    bool? compilation,
    bool? boxset,
    String? review,
    String? albumType,
    DateTime? releaseDate,
    String? label,
    double? rating,
    double? ratingMax,
    double? userrating,
    double? userratingMax,
    int? votes,
    int? year,
    String? musicBrainzAlbumId,
    String? nfoPath,
    String? directoryPath,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          title: title,
          genres: genres,
          styles: styles,
          moods: moods,
          themes: themes,
          compilation: compilation,
          boxset: boxset,
          review: review,
          albumType: albumType,
          releaseDate: releaseDate,
          label: label,
          rating: rating,
          ratingMax: ratingMax,
          userrating: userrating,
          userratingMax: userratingMax,
          votes: votes,
          year: year,
          musicBrainzAlbumId: musicBrainzAlbumId,
          nfoPath: nfoPath,
          directoryPath: directoryPath,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  @override
  Album copyWith({
    Object? id = _Undefined,
    String? title,
    Object? genres = _Undefined,
    Object? styles = _Undefined,
    Object? moods = _Undefined,
    Object? themes = _Undefined,
    bool? compilation,
    bool? boxset,
    Object? review = _Undefined,
    Object? albumType = _Undefined,
    Object? releaseDate = _Undefined,
    Object? label = _Undefined,
    Object? rating = _Undefined,
    Object? ratingMax = _Undefined,
    Object? userrating = _Undefined,
    Object? userratingMax = _Undefined,
    Object? votes = _Undefined,
    Object? year = _Undefined,
    Object? musicBrainzAlbumId = _Undefined,
    Object? nfoPath = _Undefined,
    Object? directoryPath = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Album(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      genres: genres is List<String>?
          ? genres
          : this.genres?.map((e0) => e0).toList(),
      styles: styles is List<String>?
          ? styles
          : this.styles?.map((e0) => e0).toList(),
      moods:
          moods is List<String>? ? moods : this.moods?.map((e0) => e0).toList(),
      themes: themes is List<String>?
          ? themes
          : this.themes?.map((e0) => e0).toList(),
      compilation: compilation ?? this.compilation,
      boxset: boxset ?? this.boxset,
      review: review is String? ? review : this.review,
      albumType: albumType is String? ? albumType : this.albumType,
      releaseDate: releaseDate is DateTime? ? releaseDate : this.releaseDate,
      label: label is String? ? label : this.label,
      rating: rating is double? ? rating : this.rating,
      ratingMax: ratingMax is double? ? ratingMax : this.ratingMax,
      userrating: userrating is double? ? userrating : this.userrating,
      userratingMax:
          userratingMax is double? ? userratingMax : this.userratingMax,
      votes: votes is int? ? votes : this.votes,
      year: year is int? ? year : this.year,
      musicBrainzAlbumId: musicBrainzAlbumId is String?
          ? musicBrainzAlbumId
          : this.musicBrainzAlbumId,
      nfoPath: nfoPath is String? ? nfoPath : this.nfoPath,
      directoryPath:
          directoryPath is String? ? directoryPath : this.directoryPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
