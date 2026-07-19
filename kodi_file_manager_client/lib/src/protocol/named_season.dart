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

abstract class NamedSeason implements _i1.SerializableModel {
  NamedSeason._({
    this.id,
    required this.tvShowId,
    required this.number,
    required this.name,
  });

  factory NamedSeason({
    int? id,
    required int tvShowId,
    required int number,
    required String name,
  }) = _NamedSeasonImpl;

  factory NamedSeason.fromJson(Map<String, dynamic> jsonSerialization) {
    return NamedSeason(
      id: jsonSerialization['id'] as int?,
      tvShowId: jsonSerialization['tvShowId'] as int,
      number: jsonSerialization['number'] as int,
      name: jsonSerialization['name'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int tvShowId;

  int number;

  String name;

  NamedSeason copyWith({
    int? id,
    int? tvShowId,
    int? number,
    String? name,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'tvShowId': tvShowId,
      'number': number,
      'name': name,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NamedSeasonImpl extends NamedSeason {
  _NamedSeasonImpl({
    int? id,
    required int tvShowId,
    required int number,
    required String name,
  }) : super._(
          id: id,
          tvShowId: tvShowId,
          number: number,
          name: name,
        );

  @override
  NamedSeason copyWith({
    Object? id = _Undefined,
    int? tvShowId,
    int? number,
    String? name,
  }) {
    return NamedSeason(
      id: id is int? ? id : this.id,
      tvShowId: tvShowId ?? this.tvShowId,
      number: number ?? this.number,
      name: name ?? this.name,
    );
  }
}
