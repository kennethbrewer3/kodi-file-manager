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
import 'protocol.dart' as _i2;

abstract class Rating implements _i1.SerializableModel {
  Rating._({
    this.id,
    required this.mediaKind,
    required this.mediaId,
    required this.name,
    required this.value,
    this.votes,
    this.max,
    bool? isDefault,
  }) : isDefault = isDefault ?? false;

  factory Rating({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String name,
    required double value,
    int? votes,
    double? max,
    bool? isDefault,
  }) = _RatingImpl;

  factory Rating.fromJson(Map<String, dynamic> jsonSerialization) {
    return Rating(
      id: jsonSerialization['id'] as int?,
      mediaKind:
          _i2.MediaKind.fromJson((jsonSerialization['mediaKind'] as int)),
      mediaId: jsonSerialization['mediaId'] as int,
      name: jsonSerialization['name'] as String,
      value: (jsonSerialization['value'] as num).toDouble(),
      votes: jsonSerialization['votes'] as int?,
      max: (jsonSerialization['max'] as num?)?.toDouble(),
      isDefault: jsonSerialization['isDefault'] as bool,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _i2.MediaKind mediaKind;

  int mediaId;

  String name;

  double value;

  int? votes;

  double? max;

  bool isDefault;

  Rating copyWith({
    int? id,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? name,
    double? value,
    int? votes,
    double? max,
    bool? isDefault,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'mediaKind': mediaKind.toJson(),
      'mediaId': mediaId,
      'name': name,
      'value': value,
      if (votes != null) 'votes': votes,
      if (max != null) 'max': max,
      'isDefault': isDefault,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RatingImpl extends Rating {
  _RatingImpl({
    int? id,
    required _i2.MediaKind mediaKind,
    required int mediaId,
    required String name,
    required double value,
    int? votes,
    double? max,
    bool? isDefault,
  }) : super._(
          id: id,
          mediaKind: mediaKind,
          mediaId: mediaId,
          name: name,
          value: value,
          votes: votes,
          max: max,
          isDefault: isDefault,
        );

  @override
  Rating copyWith({
    Object? id = _Undefined,
    _i2.MediaKind? mediaKind,
    int? mediaId,
    String? name,
    double? value,
    Object? votes = _Undefined,
    Object? max = _Undefined,
    bool? isDefault,
  }) {
    return Rating(
      id: id is int? ? id : this.id,
      mediaKind: mediaKind ?? this.mediaKind,
      mediaId: mediaId ?? this.mediaId,
      name: name ?? this.name,
      value: value ?? this.value,
      votes: votes is int? ? votes : this.votes,
      max: max is double? ? max : this.max,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
