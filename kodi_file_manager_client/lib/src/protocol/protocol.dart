/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

library protocol; // ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'app_exception.dart' as _i2;
import 'artwork.dart' as _i3;
import 'credit.dart' as _i4;
import 'credit_role.dart' as _i5;
import 'credit_with_person.dart' as _i6;
import 'episode.dart' as _i7;
import 'episode_detail.dart' as _i8;
import 'example.dart' as _i9;
import 'external_id.dart' as _i10;
import 'file_entry.dart' as _i11;
import 'import_result.dart' as _i12;
import 'library_root.dart' as _i13;
import 'media_kind.dart' as _i14;
import 'movie.dart' as _i15;
import 'movie_detail.dart' as _i16;
import 'named_season.dart' as _i17;
import 'nfo_snapshot.dart' as _i18;
import 'person.dart' as _i19;
import 'rating.dart' as _i20;
import 'subtitle_cue.dart' as _i21;
import 'subtitle_track.dart' as _i22;
import 'subtitle_track_detail.dart' as _i23;
import 'tv_show.dart' as _i24;
import 'tv_show_detail.dart' as _i25;
import 'protocol.dart' as _i26;
import 'package:kodi_file_manager_client/src/protocol/library_root.dart'
    as _i27;
import 'package:kodi_file_manager_client/src/protocol/file_entry.dart' as _i28;
import 'package:kodi_file_manager_client/src/protocol/tv_show.dart' as _i29;
import 'package:kodi_file_manager_client/src/protocol/episode.dart' as _i30;
import 'package:kodi_file_manager_client/src/protocol/movie.dart' as _i31;
import 'package:kodi_file_manager_client/src/protocol/person.dart' as _i32;
import 'package:kodi_file_manager_client/src/protocol/subtitle_cue.dart'
    as _i33;
export 'app_exception.dart';
export 'artwork.dart';
export 'credit.dart';
export 'credit_role.dart';
export 'credit_with_person.dart';
export 'episode.dart';
export 'episode_detail.dart';
export 'example.dart';
export 'external_id.dart';
export 'file_entry.dart';
export 'import_result.dart';
export 'library_root.dart';
export 'media_kind.dart';
export 'movie.dart';
export 'movie_detail.dart';
export 'named_season.dart';
export 'nfo_snapshot.dart';
export 'person.dart';
export 'rating.dart';
export 'subtitle_cue.dart';
export 'subtitle_track.dart';
export 'subtitle_track_detail.dart';
export 'tv_show.dart';
export 'tv_show_detail.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i2.AppException) {
      return _i2.AppException.fromJson(data) as T;
    }
    if (t == _i3.Artwork) {
      return _i3.Artwork.fromJson(data) as T;
    }
    if (t == _i4.Credit) {
      return _i4.Credit.fromJson(data) as T;
    }
    if (t == _i5.CreditRole) {
      return _i5.CreditRole.fromJson(data) as T;
    }
    if (t == _i6.CreditWithPerson) {
      return _i6.CreditWithPerson.fromJson(data) as T;
    }
    if (t == _i7.Episode) {
      return _i7.Episode.fromJson(data) as T;
    }
    if (t == _i8.EpisodeDetail) {
      return _i8.EpisodeDetail.fromJson(data) as T;
    }
    if (t == _i9.Example) {
      return _i9.Example.fromJson(data) as T;
    }
    if (t == _i10.ExternalId) {
      return _i10.ExternalId.fromJson(data) as T;
    }
    if (t == _i11.FileEntry) {
      return _i11.FileEntry.fromJson(data) as T;
    }
    if (t == _i12.ImportResult) {
      return _i12.ImportResult.fromJson(data) as T;
    }
    if (t == _i13.LibraryRoot) {
      return _i13.LibraryRoot.fromJson(data) as T;
    }
    if (t == _i14.MediaKind) {
      return _i14.MediaKind.fromJson(data) as T;
    }
    if (t == _i15.Movie) {
      return _i15.Movie.fromJson(data) as T;
    }
    if (t == _i16.MovieDetail) {
      return _i16.MovieDetail.fromJson(data) as T;
    }
    if (t == _i17.NamedSeason) {
      return _i17.NamedSeason.fromJson(data) as T;
    }
    if (t == _i18.NfoSnapshot) {
      return _i18.NfoSnapshot.fromJson(data) as T;
    }
    if (t == _i19.Person) {
      return _i19.Person.fromJson(data) as T;
    }
    if (t == _i20.Rating) {
      return _i20.Rating.fromJson(data) as T;
    }
    if (t == _i21.SubtitleCue) {
      return _i21.SubtitleCue.fromJson(data) as T;
    }
    if (t == _i22.SubtitleTrack) {
      return _i22.SubtitleTrack.fromJson(data) as T;
    }
    if (t == _i23.SubtitleTrackDetail) {
      return _i23.SubtitleTrackDetail.fromJson(data) as T;
    }
    if (t == _i24.TvShow) {
      return _i24.TvShow.fromJson(data) as T;
    }
    if (t == _i25.TvShowDetail) {
      return _i25.TvShowDetail.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.AppException?>()) {
      return (data != null ? _i2.AppException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.Artwork?>()) {
      return (data != null ? _i3.Artwork.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Credit?>()) {
      return (data != null ? _i4.Credit.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.CreditRole?>()) {
      return (data != null ? _i5.CreditRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.CreditWithPerson?>()) {
      return (data != null ? _i6.CreditWithPerson.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.Episode?>()) {
      return (data != null ? _i7.Episode.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.EpisodeDetail?>()) {
      return (data != null ? _i8.EpisodeDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Example?>()) {
      return (data != null ? _i9.Example.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.ExternalId?>()) {
      return (data != null ? _i10.ExternalId.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.FileEntry?>()) {
      return (data != null ? _i11.FileEntry.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.ImportResult?>()) {
      return (data != null ? _i12.ImportResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.LibraryRoot?>()) {
      return (data != null ? _i13.LibraryRoot.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.MediaKind?>()) {
      return (data != null ? _i14.MediaKind.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Movie?>()) {
      return (data != null ? _i15.Movie.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.MovieDetail?>()) {
      return (data != null ? _i16.MovieDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.NamedSeason?>()) {
      return (data != null ? _i17.NamedSeason.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.NfoSnapshot?>()) {
      return (data != null ? _i18.NfoSnapshot.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.Person?>()) {
      return (data != null ? _i19.Person.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.Rating?>()) {
      return (data != null ? _i20.Rating.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.SubtitleCue?>()) {
      return (data != null ? _i21.SubtitleCue.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.SubtitleTrack?>()) {
      return (data != null ? _i22.SubtitleTrack.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.SubtitleTrackDetail?>()) {
      return (data != null ? _i23.SubtitleTrackDetail.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i24.TvShow?>()) {
      return (data != null ? _i24.TvShow.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.TvShowDetail?>()) {
      return (data != null ? _i25.TvShowDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == List<_i26.Rating>) {
      return (data as List).map((e) => deserialize<_i26.Rating>(e)).toList()
          as dynamic;
    }
    if (t == List<_i26.Artwork>) {
      return (data as List).map((e) => deserialize<_i26.Artwork>(e)).toList()
          as dynamic;
    }
    if (t == List<_i26.ExternalId>) {
      return (data as List).map((e) => deserialize<_i26.ExternalId>(e)).toList()
          as dynamic;
    }
    if (t == List<_i26.CreditWithPerson>) {
      return (data as List)
          .map((e) => deserialize<_i26.CreditWithPerson>(e))
          .toList() as dynamic;
    }
    if (t == List<_i26.SubtitleTrack>) {
      return (data as List)
          .map((e) => deserialize<_i26.SubtitleTrack>(e))
          .toList() as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == List<_i26.SubtitleCue>) {
      return (data as List)
          .map((e) => deserialize<_i26.SubtitleCue>(e))
          .toList() as dynamic;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<String>(e)).toList()
          : null) as dynamic;
    }
    if (t == List<_i26.NamedSeason>) {
      return (data as List)
          .map((e) => deserialize<_i26.NamedSeason>(e))
          .toList() as dynamic;
    }
    if (t == List<_i27.LibraryRoot>) {
      return (data as List)
          .map((e) => deserialize<_i27.LibraryRoot>(e))
          .toList() as dynamic;
    }
    if (t == List<_i28.FileEntry>) {
      return (data as List).map((e) => deserialize<_i28.FileEntry>(e)).toList()
          as dynamic;
    }
    if (t == List<_i29.TvShow>) {
      return (data as List).map((e) => deserialize<_i29.TvShow>(e)).toList()
          as dynamic;
    }
    if (t == List<_i30.Episode>) {
      return (data as List).map((e) => deserialize<_i30.Episode>(e)).toList()
          as dynamic;
    }
    if (t == List<_i31.Movie>) {
      return (data as List).map((e) => deserialize<_i31.Movie>(e)).toList()
          as dynamic;
    }
    if (t == List<_i32.Person>) {
      return (data as List).map((e) => deserialize<_i32.Person>(e)).toList()
          as dynamic;
    }
    if (t == List<_i33.SubtitleCue>) {
      return (data as List)
          .map((e) => deserialize<_i33.SubtitleCue>(e))
          .toList() as dynamic;
    }
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i2.AppException) {
      return 'AppException';
    }
    if (data is _i3.Artwork) {
      return 'Artwork';
    }
    if (data is _i4.Credit) {
      return 'Credit';
    }
    if (data is _i5.CreditRole) {
      return 'CreditRole';
    }
    if (data is _i6.CreditWithPerson) {
      return 'CreditWithPerson';
    }
    if (data is _i7.Episode) {
      return 'Episode';
    }
    if (data is _i8.EpisodeDetail) {
      return 'EpisodeDetail';
    }
    if (data is _i9.Example) {
      return 'Example';
    }
    if (data is _i10.ExternalId) {
      return 'ExternalId';
    }
    if (data is _i11.FileEntry) {
      return 'FileEntry';
    }
    if (data is _i12.ImportResult) {
      return 'ImportResult';
    }
    if (data is _i13.LibraryRoot) {
      return 'LibraryRoot';
    }
    if (data is _i14.MediaKind) {
      return 'MediaKind';
    }
    if (data is _i15.Movie) {
      return 'Movie';
    }
    if (data is _i16.MovieDetail) {
      return 'MovieDetail';
    }
    if (data is _i17.NamedSeason) {
      return 'NamedSeason';
    }
    if (data is _i18.NfoSnapshot) {
      return 'NfoSnapshot';
    }
    if (data is _i19.Person) {
      return 'Person';
    }
    if (data is _i20.Rating) {
      return 'Rating';
    }
    if (data is _i21.SubtitleCue) {
      return 'SubtitleCue';
    }
    if (data is _i22.SubtitleTrack) {
      return 'SubtitleTrack';
    }
    if (data is _i23.SubtitleTrackDetail) {
      return 'SubtitleTrackDetail';
    }
    if (data is _i24.TvShow) {
      return 'TvShow';
    }
    if (data is _i25.TvShowDetail) {
      return 'TvShowDetail';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    if (data['className'] == 'AppException') {
      return deserialize<_i2.AppException>(data['data']);
    }
    if (data['className'] == 'Artwork') {
      return deserialize<_i3.Artwork>(data['data']);
    }
    if (data['className'] == 'Credit') {
      return deserialize<_i4.Credit>(data['data']);
    }
    if (data['className'] == 'CreditRole') {
      return deserialize<_i5.CreditRole>(data['data']);
    }
    if (data['className'] == 'CreditWithPerson') {
      return deserialize<_i6.CreditWithPerson>(data['data']);
    }
    if (data['className'] == 'Episode') {
      return deserialize<_i7.Episode>(data['data']);
    }
    if (data['className'] == 'EpisodeDetail') {
      return deserialize<_i8.EpisodeDetail>(data['data']);
    }
    if (data['className'] == 'Example') {
      return deserialize<_i9.Example>(data['data']);
    }
    if (data['className'] == 'ExternalId') {
      return deserialize<_i10.ExternalId>(data['data']);
    }
    if (data['className'] == 'FileEntry') {
      return deserialize<_i11.FileEntry>(data['data']);
    }
    if (data['className'] == 'ImportResult') {
      return deserialize<_i12.ImportResult>(data['data']);
    }
    if (data['className'] == 'LibraryRoot') {
      return deserialize<_i13.LibraryRoot>(data['data']);
    }
    if (data['className'] == 'MediaKind') {
      return deserialize<_i14.MediaKind>(data['data']);
    }
    if (data['className'] == 'Movie') {
      return deserialize<_i15.Movie>(data['data']);
    }
    if (data['className'] == 'MovieDetail') {
      return deserialize<_i16.MovieDetail>(data['data']);
    }
    if (data['className'] == 'NamedSeason') {
      return deserialize<_i17.NamedSeason>(data['data']);
    }
    if (data['className'] == 'NfoSnapshot') {
      return deserialize<_i18.NfoSnapshot>(data['data']);
    }
    if (data['className'] == 'Person') {
      return deserialize<_i19.Person>(data['data']);
    }
    if (data['className'] == 'Rating') {
      return deserialize<_i20.Rating>(data['data']);
    }
    if (data['className'] == 'SubtitleCue') {
      return deserialize<_i21.SubtitleCue>(data['data']);
    }
    if (data['className'] == 'SubtitleTrack') {
      return deserialize<_i22.SubtitleTrack>(data['data']);
    }
    if (data['className'] == 'SubtitleTrackDetail') {
      return deserialize<_i23.SubtitleTrackDetail>(data['data']);
    }
    if (data['className'] == 'TvShow') {
      return deserialize<_i24.TvShow>(data['data']);
    }
    if (data['className'] == 'TvShowDetail') {
      return deserialize<_i25.TvShowDetail>(data['data']);
    }
    return super.deserializeByClassName(data);
  }
}
