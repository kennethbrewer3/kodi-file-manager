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

  /// Import a single SRT from uploaded content (no server disk required).
  Future<SubtitleTrackDetail> importSrtContent(
    Session session,
    String content,
    String fileName,
  ) {
    return _repo.importSrtContent(
      session,
      content: content,
      fileName: fileName,
    );
  }

  /// Bulk import SRT uploads. Match by basename to an already-imported NFO
  /// (`Movie.nfo` + `Movie.srt` or `Movie.en.srt`).
  Future<ImportBatchResult> importSrtBatch(
    Session session,
    List<SrtUpload> uploads,
  ) {
    return _repo.importSrtBatch(session, uploads);
  }

  Future<SubtitleTrackDetail> getTrack(Session session, int trackId) {
    return _repo.getSubtitleTrack(session, trackId);
  }

  /// Create an empty subtitle track for authoring (movie or episode).
  Future<SubtitleTrackDetail> createTrack(
    Session session,
    int? movieId,
    int? episodeId,
    String? language,
  ) {
    return _repo.createSubtitleTrack(
      session,
      movieId: movieId,
      episodeId: episodeId,
      language: language,
    );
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

  /// Return current SRT content for browser download (does not write to disk).
  Future<String> previewSrt(Session session, int trackId) {
    return _repo.previewSrt(session, trackId);
  }

  /// Download subtitles from a direct .srt or .zip URL and replace this track's cues.
  Future<SubtitleTrackDetail> importFromUrl(
    Session session,
    int trackId,
    String url,
  ) {
    return _repo.importSrtFromUrl(
      session,
      trackId: trackId,
      url: url,
    );
  }
}
