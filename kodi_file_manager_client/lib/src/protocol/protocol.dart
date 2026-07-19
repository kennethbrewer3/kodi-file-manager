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
import 'album.dart' as _i2;
import 'album_artist_credit.dart' as _i3;
import 'album_artist_credit_draft.dart' as _i4;
import 'album_detail.dart' as _i5;
import 'app_exception.dart' as _i6;
import 'artist.dart' as _i7;
import 'artist_detail.dart' as _i8;
import 'artwork.dart' as _i9;
import 'clear_database_result.dart' as _i10;
import 'credit.dart' as _i11;
import 'credit_draft.dart' as _i12;
import 'credit_role.dart' as _i13;
import 'credit_with_person.dart' as _i14;
import 'episode.dart' as _i15;
import 'episode_detail.dart' as _i16;
import 'example.dart' as _i17;
import 'external_id.dart' as _i18;
import 'file_entry.dart' as _i19;
import 'import_batch_result.dart' as _i20;
import 'import_item_result.dart' as _i21;
import 'import_result.dart' as _i22;
import 'library_root.dart' as _i23;
import 'media_kind.dart' as _i24;
import 'movie.dart' as _i25;
import 'movie_detail.dart' as _i26;
import 'music_video.dart' as _i27;
import 'music_video_detail.dart' as _i28;
import 'named_season.dart' as _i29;
import 'nfo_snapshot.dart' as _i30;
import 'nfo_upload.dart' as _i31;
import 'person.dart' as _i32;
import 'person_credit_summary.dart' as _i33;
import 'person_detail.dart' as _i34;
import 'rating.dart' as _i35;
import 'srt_upload.dart' as _i36;
import 'subtitle_cue.dart' as _i37;
import 'subtitle_track.dart' as _i38;
import 'subtitle_track_detail.dart' as _i39;
import 'tv_show.dart' as _i40;
import 'tv_show_detail.dart' as _i41;
import 'tvdb_import_result.dart' as _i42;
import 'protocol.dart' as _i43;
import 'package:kodi_file_manager_client/src/protocol/library_root.dart'
    as _i44;
import 'package:kodi_file_manager_client/src/protocol/file_entry.dart' as _i45;
import 'package:kodi_file_manager_client/src/protocol/nfo_upload.dart' as _i46;
import 'package:kodi_file_manager_client/src/protocol/tv_show.dart' as _i47;
import 'package:kodi_file_manager_client/src/protocol/episode.dart' as _i48;
import 'package:kodi_file_manager_client/src/protocol/movie.dart' as _i49;
import 'package:kodi_file_manager_client/src/protocol/music_video.dart' as _i50;
import 'package:kodi_file_manager_client/src/protocol/album.dart' as _i51;
import 'package:kodi_file_manager_client/src/protocol/album_artist_credit_draft.dart'
    as _i52;
import 'package:kodi_file_manager_client/src/protocol/artist.dart' as _i53;
import 'package:kodi_file_manager_client/src/protocol/rating.dart' as _i54;
import 'package:kodi_file_manager_client/src/protocol/external_id.dart' as _i55;
import 'package:kodi_file_manager_client/src/protocol/named_season.dart'
    as _i56;
import 'package:kodi_file_manager_client/src/protocol/credit_draft.dart'
    as _i57;
import 'package:kodi_file_manager_client/src/protocol/artwork.dart' as _i58;
import 'package:kodi_file_manager_client/src/protocol/person.dart' as _i59;
import 'package:kodi_file_manager_client/src/protocol/srt_upload.dart' as _i60;
import 'package:kodi_file_manager_client/src/protocol/subtitle_cue.dart'
    as _i61;
export 'album.dart';
export 'album_artist_credit.dart';
export 'album_artist_credit_draft.dart';
export 'album_detail.dart';
export 'app_exception.dart';
export 'artist.dart';
export 'artist_detail.dart';
export 'artwork.dart';
export 'clear_database_result.dart';
export 'credit.dart';
export 'credit_draft.dart';
export 'credit_role.dart';
export 'credit_with_person.dart';
export 'episode.dart';
export 'episode_detail.dart';
export 'example.dart';
export 'external_id.dart';
export 'file_entry.dart';
export 'import_batch_result.dart';
export 'import_item_result.dart';
export 'import_result.dart';
export 'library_root.dart';
export 'media_kind.dart';
export 'movie.dart';
export 'movie_detail.dart';
export 'music_video.dart';
export 'music_video_detail.dart';
export 'named_season.dart';
export 'nfo_snapshot.dart';
export 'nfo_upload.dart';
export 'person.dart';
export 'person_credit_summary.dart';
export 'person_detail.dart';
export 'rating.dart';
export 'srt_upload.dart';
export 'subtitle_cue.dart';
export 'subtitle_track.dart';
export 'subtitle_track_detail.dart';
export 'tv_show.dart';
export 'tv_show_detail.dart';
export 'tvdb_import_result.dart';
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
    if (t == _i2.Album) {
      return _i2.Album.fromJson(data) as T;
    }
    if (t == _i3.AlbumArtistCredit) {
      return _i3.AlbumArtistCredit.fromJson(data) as T;
    }
    if (t == _i4.AlbumArtistCreditDraft) {
      return _i4.AlbumArtistCreditDraft.fromJson(data) as T;
    }
    if (t == _i5.AlbumDetail) {
      return _i5.AlbumDetail.fromJson(data) as T;
    }
    if (t == _i6.AppException) {
      return _i6.AppException.fromJson(data) as T;
    }
    if (t == _i7.Artist) {
      return _i7.Artist.fromJson(data) as T;
    }
    if (t == _i8.ArtistDetail) {
      return _i8.ArtistDetail.fromJson(data) as T;
    }
    if (t == _i9.Artwork) {
      return _i9.Artwork.fromJson(data) as T;
    }
    if (t == _i10.ClearDatabaseResult) {
      return _i10.ClearDatabaseResult.fromJson(data) as T;
    }
    if (t == _i11.Credit) {
      return _i11.Credit.fromJson(data) as T;
    }
    if (t == _i12.CreditDraft) {
      return _i12.CreditDraft.fromJson(data) as T;
    }
    if (t == _i13.CreditRole) {
      return _i13.CreditRole.fromJson(data) as T;
    }
    if (t == _i14.CreditWithPerson) {
      return _i14.CreditWithPerson.fromJson(data) as T;
    }
    if (t == _i15.Episode) {
      return _i15.Episode.fromJson(data) as T;
    }
    if (t == _i16.EpisodeDetail) {
      return _i16.EpisodeDetail.fromJson(data) as T;
    }
    if (t == _i17.Example) {
      return _i17.Example.fromJson(data) as T;
    }
    if (t == _i18.ExternalId) {
      return _i18.ExternalId.fromJson(data) as T;
    }
    if (t == _i19.FileEntry) {
      return _i19.FileEntry.fromJson(data) as T;
    }
    if (t == _i20.ImportBatchResult) {
      return _i20.ImportBatchResult.fromJson(data) as T;
    }
    if (t == _i21.ImportItemResult) {
      return _i21.ImportItemResult.fromJson(data) as T;
    }
    if (t == _i22.ImportResult) {
      return _i22.ImportResult.fromJson(data) as T;
    }
    if (t == _i23.LibraryRoot) {
      return _i23.LibraryRoot.fromJson(data) as T;
    }
    if (t == _i24.MediaKind) {
      return _i24.MediaKind.fromJson(data) as T;
    }
    if (t == _i25.Movie) {
      return _i25.Movie.fromJson(data) as T;
    }
    if (t == _i26.MovieDetail) {
      return _i26.MovieDetail.fromJson(data) as T;
    }
    if (t == _i27.MusicVideo) {
      return _i27.MusicVideo.fromJson(data) as T;
    }
    if (t == _i28.MusicVideoDetail) {
      return _i28.MusicVideoDetail.fromJson(data) as T;
    }
    if (t == _i29.NamedSeason) {
      return _i29.NamedSeason.fromJson(data) as T;
    }
    if (t == _i30.NfoSnapshot) {
      return _i30.NfoSnapshot.fromJson(data) as T;
    }
    if (t == _i31.NfoUpload) {
      return _i31.NfoUpload.fromJson(data) as T;
    }
    if (t == _i32.Person) {
      return _i32.Person.fromJson(data) as T;
    }
    if (t == _i33.PersonCreditSummary) {
      return _i33.PersonCreditSummary.fromJson(data) as T;
    }
    if (t == _i34.PersonDetail) {
      return _i34.PersonDetail.fromJson(data) as T;
    }
    if (t == _i35.Rating) {
      return _i35.Rating.fromJson(data) as T;
    }
    if (t == _i36.SrtUpload) {
      return _i36.SrtUpload.fromJson(data) as T;
    }
    if (t == _i37.SubtitleCue) {
      return _i37.SubtitleCue.fromJson(data) as T;
    }
    if (t == _i38.SubtitleTrack) {
      return _i38.SubtitleTrack.fromJson(data) as T;
    }
    if (t == _i39.SubtitleTrackDetail) {
      return _i39.SubtitleTrackDetail.fromJson(data) as T;
    }
    if (t == _i40.TvShow) {
      return _i40.TvShow.fromJson(data) as T;
    }
    if (t == _i41.TvShowDetail) {
      return _i41.TvShowDetail.fromJson(data) as T;
    }
    if (t == _i42.TvdbImportResult) {
      return _i42.TvdbImportResult.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Album?>()) {
      return (data != null ? _i2.Album.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AlbumArtistCredit?>()) {
      return (data != null ? _i3.AlbumArtistCredit.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.AlbumArtistCreditDraft?>()) {
      return (data != null ? _i4.AlbumArtistCreditDraft.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i5.AlbumDetail?>()) {
      return (data != null ? _i5.AlbumDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.AppException?>()) {
      return (data != null ? _i6.AppException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.Artist?>()) {
      return (data != null ? _i7.Artist.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.ArtistDetail?>()) {
      return (data != null ? _i8.ArtistDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Artwork?>()) {
      return (data != null ? _i9.Artwork.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.ClearDatabaseResult?>()) {
      return (data != null ? _i10.ClearDatabaseResult.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i11.Credit?>()) {
      return (data != null ? _i11.Credit.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.CreditDraft?>()) {
      return (data != null ? _i12.CreditDraft.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.CreditRole?>()) {
      return (data != null ? _i13.CreditRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.CreditWithPerson?>()) {
      return (data != null ? _i14.CreditWithPerson.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Episode?>()) {
      return (data != null ? _i15.Episode.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.EpisodeDetail?>()) {
      return (data != null ? _i16.EpisodeDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.Example?>()) {
      return (data != null ? _i17.Example.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.ExternalId?>()) {
      return (data != null ? _i18.ExternalId.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.FileEntry?>()) {
      return (data != null ? _i19.FileEntry.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.ImportBatchResult?>()) {
      return (data != null ? _i20.ImportBatchResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.ImportItemResult?>()) {
      return (data != null ? _i21.ImportItemResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.ImportResult?>()) {
      return (data != null ? _i22.ImportResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.LibraryRoot?>()) {
      return (data != null ? _i23.LibraryRoot.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.MediaKind?>()) {
      return (data != null ? _i24.MediaKind.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.Movie?>()) {
      return (data != null ? _i25.Movie.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.MovieDetail?>()) {
      return (data != null ? _i26.MovieDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.MusicVideo?>()) {
      return (data != null ? _i27.MusicVideo.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i28.MusicVideoDetail?>()) {
      return (data != null ? _i28.MusicVideoDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i29.NamedSeason?>()) {
      return (data != null ? _i29.NamedSeason.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.NfoSnapshot?>()) {
      return (data != null ? _i30.NfoSnapshot.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.NfoUpload?>()) {
      return (data != null ? _i31.NfoUpload.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.Person?>()) {
      return (data != null ? _i32.Person.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.PersonCreditSummary?>()) {
      return (data != null ? _i33.PersonCreditSummary.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i34.PersonDetail?>()) {
      return (data != null ? _i34.PersonDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i35.Rating?>()) {
      return (data != null ? _i35.Rating.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i36.SrtUpload?>()) {
      return (data != null ? _i36.SrtUpload.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i37.SubtitleCue?>()) {
      return (data != null ? _i37.SubtitleCue.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.SubtitleTrack?>()) {
      return (data != null ? _i38.SubtitleTrack.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i39.SubtitleTrackDetail?>()) {
      return (data != null ? _i39.SubtitleTrackDetail.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i40.TvShow?>()) {
      return (data != null ? _i40.TvShow.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i41.TvShowDetail?>()) {
      return (data != null ? _i41.TvShowDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i42.TvdbImportResult?>()) {
      return (data != null ? _i42.TvdbImportResult.fromJson(data) : null) as T;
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
    if (t == List<_i43.AlbumArtistCredit>) {
      return (data as List)
          .map((e) => deserialize<_i43.AlbumArtistCredit>(e))
          .toList() as dynamic;
    }
    if (t == List<_i43.Artwork>) {
      return (data as List).map((e) => deserialize<_i43.Artwork>(e)).toList()
          as dynamic;
    }
    if (t == List<_i43.ExternalId>) {
      return (data as List).map((e) => deserialize<_i43.ExternalId>(e)).toList()
          as dynamic;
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
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList()
          as dynamic;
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
    if (t == List<_i43.Rating>) {
      return (data as List).map((e) => deserialize<_i43.Rating>(e)).toList()
          as dynamic;
    }
    if (t == List<_i43.CreditWithPerson>) {
      return (data as List)
          .map((e) => deserialize<_i43.CreditWithPerson>(e))
          .toList() as dynamic;
    }
    if (t == List<_i43.SubtitleTrack>) {
      return (data as List)
          .map((e) => deserialize<_i43.SubtitleTrack>(e))
          .toList() as dynamic;
    }
    if (t == List<_i43.ImportItemResult>) {
      return (data as List)
          .map((e) => deserialize<_i43.ImportItemResult>(e))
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
    if (t == List<_i43.PersonCreditSummary>) {
      return (data as List)
          .map((e) => deserialize<_i43.PersonCreditSummary>(e))
          .toList() as dynamic;
    }
    if (t == List<_i43.SubtitleCue>) {
      return (data as List)
          .map((e) => deserialize<_i43.SubtitleCue>(e))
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
    if (t == List<_i43.NamedSeason>) {
      return (data as List)
          .map((e) => deserialize<_i43.NamedSeason>(e))
          .toList() as dynamic;
    }
    if (t == List<_i44.LibraryRoot>) {
      return (data as List)
          .map((e) => deserialize<_i44.LibraryRoot>(e))
          .toList() as dynamic;
    }
    if (t == List<_i45.FileEntry>) {
      return (data as List).map((e) => deserialize<_i45.FileEntry>(e)).toList()
          as dynamic;
    }
    if (t == List<_i46.NfoUpload>) {
      return (data as List).map((e) => deserialize<_i46.NfoUpload>(e)).toList()
          as dynamic;
    }
    if (t == List<_i47.TvShow>) {
      return (data as List).map((e) => deserialize<_i47.TvShow>(e)).toList()
          as dynamic;
    }
    if (t == List<_i48.Episode>) {
      return (data as List).map((e) => deserialize<_i48.Episode>(e)).toList()
          as dynamic;
    }
    if (t == List<_i49.Movie>) {
      return (data as List).map((e) => deserialize<_i49.Movie>(e)).toList()
          as dynamic;
    }
    if (t == List<_i50.MusicVideo>) {
      return (data as List).map((e) => deserialize<_i50.MusicVideo>(e)).toList()
          as dynamic;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as dynamic;
    }
    if (t == List<_i51.Album>) {
      return (data as List).map((e) => deserialize<_i51.Album>(e)).toList()
          as dynamic;
    }
    if (t == List<_i52.AlbumArtistCreditDraft>) {
      return (data as List)
          .map((e) => deserialize<_i52.AlbumArtistCreditDraft>(e))
          .toList() as dynamic;
    }
    if (t == List<_i53.Artist>) {
      return (data as List).map((e) => deserialize<_i53.Artist>(e)).toList()
          as dynamic;
    }
    if (t == List<_i54.Rating>) {
      return (data as List).map((e) => deserialize<_i54.Rating>(e)).toList()
          as dynamic;
    }
    if (t == List<_i55.ExternalId>) {
      return (data as List).map((e) => deserialize<_i55.ExternalId>(e)).toList()
          as dynamic;
    }
    if (t == List<_i56.NamedSeason>) {
      return (data as List)
          .map((e) => deserialize<_i56.NamedSeason>(e))
          .toList() as dynamic;
    }
    if (t == List<_i57.CreditDraft>) {
      return (data as List)
          .map((e) => deserialize<_i57.CreditDraft>(e))
          .toList() as dynamic;
    }
    if (t == List<_i58.Artwork>) {
      return (data as List).map((e) => deserialize<_i58.Artwork>(e)).toList()
          as dynamic;
    }
    if (t == List<_i59.Person>) {
      return (data as List).map((e) => deserialize<_i59.Person>(e)).toList()
          as dynamic;
    }
    if (t == List<_i60.SrtUpload>) {
      return (data as List).map((e) => deserialize<_i60.SrtUpload>(e)).toList()
          as dynamic;
    }
    if (t == List<_i61.SubtitleCue>) {
      return (data as List)
          .map((e) => deserialize<_i61.SubtitleCue>(e))
          .toList() as dynamic;
    }
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i2.Album) {
      return 'Album';
    }
    if (data is _i3.AlbumArtistCredit) {
      return 'AlbumArtistCredit';
    }
    if (data is _i4.AlbumArtistCreditDraft) {
      return 'AlbumArtistCreditDraft';
    }
    if (data is _i5.AlbumDetail) {
      return 'AlbumDetail';
    }
    if (data is _i6.AppException) {
      return 'AppException';
    }
    if (data is _i7.Artist) {
      return 'Artist';
    }
    if (data is _i8.ArtistDetail) {
      return 'ArtistDetail';
    }
    if (data is _i9.Artwork) {
      return 'Artwork';
    }
    if (data is _i10.ClearDatabaseResult) {
      return 'ClearDatabaseResult';
    }
    if (data is _i11.Credit) {
      return 'Credit';
    }
    if (data is _i12.CreditDraft) {
      return 'CreditDraft';
    }
    if (data is _i13.CreditRole) {
      return 'CreditRole';
    }
    if (data is _i14.CreditWithPerson) {
      return 'CreditWithPerson';
    }
    if (data is _i15.Episode) {
      return 'Episode';
    }
    if (data is _i16.EpisodeDetail) {
      return 'EpisodeDetail';
    }
    if (data is _i17.Example) {
      return 'Example';
    }
    if (data is _i18.ExternalId) {
      return 'ExternalId';
    }
    if (data is _i19.FileEntry) {
      return 'FileEntry';
    }
    if (data is _i20.ImportBatchResult) {
      return 'ImportBatchResult';
    }
    if (data is _i21.ImportItemResult) {
      return 'ImportItemResult';
    }
    if (data is _i22.ImportResult) {
      return 'ImportResult';
    }
    if (data is _i23.LibraryRoot) {
      return 'LibraryRoot';
    }
    if (data is _i24.MediaKind) {
      return 'MediaKind';
    }
    if (data is _i25.Movie) {
      return 'Movie';
    }
    if (data is _i26.MovieDetail) {
      return 'MovieDetail';
    }
    if (data is _i27.MusicVideo) {
      return 'MusicVideo';
    }
    if (data is _i28.MusicVideoDetail) {
      return 'MusicVideoDetail';
    }
    if (data is _i29.NamedSeason) {
      return 'NamedSeason';
    }
    if (data is _i30.NfoSnapshot) {
      return 'NfoSnapshot';
    }
    if (data is _i31.NfoUpload) {
      return 'NfoUpload';
    }
    if (data is _i32.Person) {
      return 'Person';
    }
    if (data is _i33.PersonCreditSummary) {
      return 'PersonCreditSummary';
    }
    if (data is _i34.PersonDetail) {
      return 'PersonDetail';
    }
    if (data is _i35.Rating) {
      return 'Rating';
    }
    if (data is _i36.SrtUpload) {
      return 'SrtUpload';
    }
    if (data is _i37.SubtitleCue) {
      return 'SubtitleCue';
    }
    if (data is _i38.SubtitleTrack) {
      return 'SubtitleTrack';
    }
    if (data is _i39.SubtitleTrackDetail) {
      return 'SubtitleTrackDetail';
    }
    if (data is _i40.TvShow) {
      return 'TvShow';
    }
    if (data is _i41.TvShowDetail) {
      return 'TvShowDetail';
    }
    if (data is _i42.TvdbImportResult) {
      return 'TvdbImportResult';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    if (data['className'] == 'Album') {
      return deserialize<_i2.Album>(data['data']);
    }
    if (data['className'] == 'AlbumArtistCredit') {
      return deserialize<_i3.AlbumArtistCredit>(data['data']);
    }
    if (data['className'] == 'AlbumArtistCreditDraft') {
      return deserialize<_i4.AlbumArtistCreditDraft>(data['data']);
    }
    if (data['className'] == 'AlbumDetail') {
      return deserialize<_i5.AlbumDetail>(data['data']);
    }
    if (data['className'] == 'AppException') {
      return deserialize<_i6.AppException>(data['data']);
    }
    if (data['className'] == 'Artist') {
      return deserialize<_i7.Artist>(data['data']);
    }
    if (data['className'] == 'ArtistDetail') {
      return deserialize<_i8.ArtistDetail>(data['data']);
    }
    if (data['className'] == 'Artwork') {
      return deserialize<_i9.Artwork>(data['data']);
    }
    if (data['className'] == 'ClearDatabaseResult') {
      return deserialize<_i10.ClearDatabaseResult>(data['data']);
    }
    if (data['className'] == 'Credit') {
      return deserialize<_i11.Credit>(data['data']);
    }
    if (data['className'] == 'CreditDraft') {
      return deserialize<_i12.CreditDraft>(data['data']);
    }
    if (data['className'] == 'CreditRole') {
      return deserialize<_i13.CreditRole>(data['data']);
    }
    if (data['className'] == 'CreditWithPerson') {
      return deserialize<_i14.CreditWithPerson>(data['data']);
    }
    if (data['className'] == 'Episode') {
      return deserialize<_i15.Episode>(data['data']);
    }
    if (data['className'] == 'EpisodeDetail') {
      return deserialize<_i16.EpisodeDetail>(data['data']);
    }
    if (data['className'] == 'Example') {
      return deserialize<_i17.Example>(data['data']);
    }
    if (data['className'] == 'ExternalId') {
      return deserialize<_i18.ExternalId>(data['data']);
    }
    if (data['className'] == 'FileEntry') {
      return deserialize<_i19.FileEntry>(data['data']);
    }
    if (data['className'] == 'ImportBatchResult') {
      return deserialize<_i20.ImportBatchResult>(data['data']);
    }
    if (data['className'] == 'ImportItemResult') {
      return deserialize<_i21.ImportItemResult>(data['data']);
    }
    if (data['className'] == 'ImportResult') {
      return deserialize<_i22.ImportResult>(data['data']);
    }
    if (data['className'] == 'LibraryRoot') {
      return deserialize<_i23.LibraryRoot>(data['data']);
    }
    if (data['className'] == 'MediaKind') {
      return deserialize<_i24.MediaKind>(data['data']);
    }
    if (data['className'] == 'Movie') {
      return deserialize<_i25.Movie>(data['data']);
    }
    if (data['className'] == 'MovieDetail') {
      return deserialize<_i26.MovieDetail>(data['data']);
    }
    if (data['className'] == 'MusicVideo') {
      return deserialize<_i27.MusicVideo>(data['data']);
    }
    if (data['className'] == 'MusicVideoDetail') {
      return deserialize<_i28.MusicVideoDetail>(data['data']);
    }
    if (data['className'] == 'NamedSeason') {
      return deserialize<_i29.NamedSeason>(data['data']);
    }
    if (data['className'] == 'NfoSnapshot') {
      return deserialize<_i30.NfoSnapshot>(data['data']);
    }
    if (data['className'] == 'NfoUpload') {
      return deserialize<_i31.NfoUpload>(data['data']);
    }
    if (data['className'] == 'Person') {
      return deserialize<_i32.Person>(data['data']);
    }
    if (data['className'] == 'PersonCreditSummary') {
      return deserialize<_i33.PersonCreditSummary>(data['data']);
    }
    if (data['className'] == 'PersonDetail') {
      return deserialize<_i34.PersonDetail>(data['data']);
    }
    if (data['className'] == 'Rating') {
      return deserialize<_i35.Rating>(data['data']);
    }
    if (data['className'] == 'SrtUpload') {
      return deserialize<_i36.SrtUpload>(data['data']);
    }
    if (data['className'] == 'SubtitleCue') {
      return deserialize<_i37.SubtitleCue>(data['data']);
    }
    if (data['className'] == 'SubtitleTrack') {
      return deserialize<_i38.SubtitleTrack>(data['data']);
    }
    if (data['className'] == 'SubtitleTrackDetail') {
      return deserialize<_i39.SubtitleTrackDetail>(data['data']);
    }
    if (data['className'] == 'TvShow') {
      return deserialize<_i40.TvShow>(data['data']);
    }
    if (data['className'] == 'TvShowDetail') {
      return deserialize<_i41.TvShowDetail>(data['data']);
    }
    if (data['className'] == 'TvdbImportResult') {
      return deserialize<_i42.TvdbImportResult>(data['data']);
    }
    return super.deserializeByClassName(data);
  }
}
