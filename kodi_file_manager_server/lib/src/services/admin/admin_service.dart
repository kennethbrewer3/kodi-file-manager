import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/artwork/artwork_image_service.dart';
import 'package:kodi_file_manager_server/src/services/library/library_path_service.dart';
import 'package:kodi_file_manager_server/src/services/person/person_image_service.dart';
import 'package:serverpod/serverpod.dart';

class AdminService {
  final _personImages = PersonImageService();
  final _artworkImages = ArtworkImageService();

  /// Deletes all application domain rows (not Serverpod internal tables).
  Future<ClearDatabaseResult> clearAllData(Session session) async {
    final details = <String>[];
    var totalDeleted = 0;

    Future<void> wipe(
      String label,
      Future<int> Function() deleteAll,
    ) async {
      final count = await deleteAll();
      details.add('$label: $count');
      totalDeleted += count;
    }

    // Children first to satisfy foreign keys.
    await wipe(
      'subtitle_cue',
      () => _deleteAll(session, () => SubtitleCue.db.find(session),
          (row) => SubtitleCue.db.deleteRow(session, row)),
    );
    await wipe(
      'subtitle_track',
      () => _deleteAll(session, () => SubtitleTrack.db.find(session),
          (row) => SubtitleTrack.db.deleteRow(session, row)),
    );
    await wipe(
      'credit',
      () => _deleteAll(session, () => Credit.db.find(session),
          (row) => Credit.db.deleteRow(session, row)),
    );
    await wipe(
      'rating',
      () => _deleteAll(session, () => Rating.db.find(session),
          (row) => Rating.db.deleteRow(session, row)),
    );
    await wipe(
      'artwork',
      () => _deleteAll(session, () => Artwork.db.find(session),
          (row) => Artwork.db.deleteRow(session, row)),
    );
    await wipe(
      'external_id',
      () => _deleteAll(session, () => ExternalId.db.find(session),
          (row) => ExternalId.db.deleteRow(session, row)),
    );
    await wipe(
      'named_season',
      () => _deleteAll(session, () => NamedSeason.db.find(session),
          (row) => NamedSeason.db.deleteRow(session, row)),
    );
    await wipe(
      'nfo_snapshot',
      () => _deleteAll(session, () => NfoSnapshot.db.find(session),
          (row) => NfoSnapshot.db.deleteRow(session, row)),
    );
    await wipe(
      'episode',
      () => _deleteAll(session, () => Episode.db.find(session),
          (row) => Episode.db.deleteRow(session, row)),
    );
    await wipe(
      'movie',
      () => _deleteAll(session, () => Movie.db.find(session),
          (row) => Movie.db.deleteRow(session, row)),
    );
    await wipe(
      'music_video',
      () => _deleteAll(session, () => MusicVideo.db.find(session),
          (row) => MusicVideo.db.deleteRow(session, row)),
    );
    await wipe(
      'album_artist_credit',
      () => _deleteAll(session, () => AlbumArtistCredit.db.find(session),
          (row) => AlbumArtistCredit.db.deleteRow(session, row)),
    );
    await wipe(
      'album',
      () => _deleteAll(session, () => Album.db.find(session),
          (row) => Album.db.deleteRow(session, row)),
    );
    await wipe(
      'artist',
      () => _deleteAll(session, () => Artist.db.find(session),
          (row) => Artist.db.deleteRow(session, row)),
    );
    await wipe(
      'tv_show',
      () => _deleteAll(session, () => TvShow.db.find(session),
          (row) => TvShow.db.deleteRow(session, row)),
    );
    await wipe(
      'person',
      () => _deleteAll(session, () => Person.db.find(session),
          (row) => Person.db.deleteRow(session, row)),
    );
    await wipe(
      'library_root',
      () => _deleteAll(session, () => LibraryRoot.db.find(session),
          (row) => LibraryRoot.db.deleteRow(session, row)),
    );

    final personImagesDeleted = await _personImages.deleteAllImages();
    details.add('person_images: $personImagesDeleted');
    totalDeleted += personImagesDeleted;

    final artworkImagesDeleted = await _artworkImages.deleteAllImages();
    details.add('artwork_images: $artworkImagesDeleted');
    totalDeleted += artworkImagesDeleted;

    final mediaRoot =
        await LibraryPathService().ensureDefaultMediaRoot(session);

    return ClearDatabaseResult(
      message: mediaRoot == null
          ? 'Cleared $totalDeleted rows/files across application data.'
          : 'Cleared $totalDeleted rows/files. Re-created default /media library root.',
      totalDeleted: totalDeleted,
      details: details,
    );
  }

  Future<int> _deleteAll<T extends TableRow>(
    Session session,
    Future<List<T>> Function() findAll,
    Future<T> Function(T row) deleteRow,
  ) async {
    final rows = await findAll();
    for (final row in rows) {
      await deleteRow(row);
    }
    return rows.length;
  }
}
