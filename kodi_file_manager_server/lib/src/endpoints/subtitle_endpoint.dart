import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/media/media_repository.dart';
import 'package:serverpod/serverpod.dart';

class SubtitleEndpoint extends Endpoint {
  final _repo = MediaRepository();

  Future<SubtitleTrackDetail> importSrt(
    Session session,
    String srtPath,
    int? episodeId,
    int? movieId,
    String? language,
  ) {
    return _repo.importSrt(
      session,
      srtPath: srtPath,
      episodeId: episodeId,
      movieId: movieId,
      language: language,
    );
  }

  Future<SubtitleTrackDetail> getTrack(Session session, int trackId) {
    return _repo.getSubtitleTrack(session, trackId);
  }

  Future<SubtitleTrackDetail> saveCues(
    Session session,
    int trackId,
    List<SubtitleCue> cues,
  ) {
    return _repo.saveSubtitleCues(
      session,
      trackId: trackId,
      cues: cues,
    );
  }

  Future<String> exportSrt(Session session, int trackId) {
    return _repo.exportSrt(session, trackId);
  }
}
