import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/download_file.dart';
import '../utils/nfo_file_name.dart';
import '../widgets/media_image_editor.dart';
import '../widgets/media_poster.dart';
import '../widgets/metadata/artwork_rows_editor.dart';
import '../widgets/metadata/credits_editor.dart';
import '../widgets/metadata/external_ids_editor.dart';
import '../widgets/metadata/form_fields.dart';
import '../widgets/metadata/ratings_editor.dart';
import '../widgets/metadata/string_list_editor.dart';

class MusicVideoDetailScreen extends StatefulWidget {
  const MusicVideoDetailScreen({super.key, required this.musicVideoId});

  final int musicVideoId;

  @override
  State<MusicVideoDetailScreen> createState() => _MusicVideoDetailScreenState();
}

class _MusicVideoDetailScreenState extends State<MusicVideoDetailScreen> {
  late Future<MusicVideoDetail> _future;
  MusicVideo? _video;
  List<Rating> _ratings = [];
  List<ExternalId> _externalIds = [];
  List<EditableCredit> _credits = [];
  List<Artwork> _artwork = [];
  String? _status;
  bool _busy = false;
  int _posterToken = 0;
  int _formEpoch = 0;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<MusicVideoDetail> _load() async {
    final detail = await client.nfo.getMusicVideoDetail(widget.musicVideoId);
    _video = detail.musicVideo;
    _ratings = [...detail.ratings];
    _externalIds = [...detail.externalIds];
    _credits = editableCreditsFrom(detail.credits);
    _artwork = [...detail.artwork];
    _formEpoch++;
    return detail;
  }

  void _reload() {
    setState(() {
      _status = null;
      _future = _load();
    });
  }

  Future<void> _save() async {
    final video = _video;
    if (video == null) return;
    if (video.title.trim().isEmpty) {
      setState(() => _status = 'Title is required');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      await client.nfo.updateMusicVideo(video);
      await client.nfo.replaceRatings(
        MediaKind.musicVideo,
        widget.musicVideoId,
        _ratings,
      );
      await client.nfo.replaceExternalIds(
        MediaKind.musicVideo,
        widget.musicVideoId,
        _externalIds,
      );
      await client.nfo.replaceCredits(
        MediaKind.musicVideo,
        widget.musicVideoId,
        creditDraftsFromEditable(_credits),
      );
      await client.nfo.replaceArtwork(
        MediaKind.musicVideo,
        widget.musicVideoId,
        _artwork,
      );
      setState(() => _status = 'Saved to database');
      _reload();
    } catch (e) {
      setState(() => _status = 'Save failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final path = await client.nfo.exportNfo(
      MediaKind.musicVideo,
      widget.musicVideoId,
    );
    setState(() => _status = 'Exported NFO to $path');
  }

  Future<void> _downloadNfo(MusicVideo video) async {
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final xml = await client.nfo.previewNfoXml(
        MediaKind.musicVideo,
        widget.musicVideoId,
      );
      final fileName = nfoFileName(
        nfoPath: video.nfoPath,
        title: video.title,
        fallback: 'musicvideo',
      );
      downloadTextFile(fileName, xml);
      setState(() => _status = 'Downloaded $fileName');
    } catch (e) {
      setState(() => _status = 'Download failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  bool _hasLocalPoster(MusicVideoDetail detail) {
    return detail.artwork.any(
      (art) =>
          art.localImagePath != null &&
          art.aspect.toLowerCase() != 'fanart',
    );
  }

  Future<void> _restore({required bool preferOriginal}) async {
    final path = await client.nfo.restoreNfo(
      MediaKind.musicVideo,
      widget.musicVideoId,
      preferOriginal,
    );
    setState(() => _status = 'Restored NFO to $path');
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Music Video')),
      body: FutureBuilder<MusicVideoDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              _video == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError && _video == null) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final detail = snapshot.data;
          final video = _video;
          if (video == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            key: ValueKey('music-video-form-$_formEpoch'),
            children: [
              Center(
                child: MediaPoster(
                  mediaId: widget.musicVideoId,
                  kind: MediaPosterKind.musicVideo,
                  hasLocalPoster:
                      detail != null ? _hasLocalPoster(detail) : false,
                  width: 180,
                  height: 270,
                  placeholderIcon: Icons.music_video_outlined,
                  refreshToken: _posterToken,
                ),
              ),
              const SizedBox(height: 16),
              MediaImageEditor(
                mediaKind: MediaKind.musicVideo,
                mediaId: widget.musicVideoId,
                title: 'Poster',
                onChanged: () {
                  setState(() => _posterToken++);
                  _reload();
                },
              ),
              MetaSection(title: 'Core', children: [
                  MetaTextField(
                    label: 'Title',
                    value: video.title,
                    onChanged: (v) => video.title = v ?? '',
                  ),
                  MetaTextField(
                    label: 'Sort title',
                    value: video.sortTitle,
                    onChanged: (v) => video.sortTitle = v,
                  ),
                  StringListEditor(
                    label: 'Artists',
                    values: video.artists ?? const [],
                    onChanged: (v) =>
                        setState(() => video.artists = v.isEmpty ? null : v),
                  ),
                  MetaTextField(
                    label: 'Album',
                    value: video.album,
                    onChanged: (v) => video.album = v,
                  ),
                  MetaIntField(
                    label: 'Track',
                    value: video.track,
                    onChanged: (v) => video.track = v,
                  ),
                  MetaTextField(
                    label: 'Tagline',
                    value: video.tagline,
                    onChanged: (v) => video.tagline = v,
                  ),
                  MetaTextField(
                    label: 'Plot',
                    value: video.plot,
                    maxLines: 5,
                    onChanged: (v) => video.plot = v,
                  ),
                  MetaTextField(
                    label: 'Outline',
                    value: video.outline,
                    maxLines: 3,
                    onChanged: (v) => video.outline = v,
                  ),
              ]),
              MetaSection(title: 'Classification', children: [
                  MetaTextField(
                    label: 'MPAA',
                    value: video.mpaa,
                    onChanged: (v) => video.mpaa = v,
                  ),
                  MetaTextField(
                    label: 'Certification',
                    value: video.certification,
                    onChanged: (v) => video.certification = v,
                  ),
                  MetaTextField(
                    label: 'Status',
                    value: video.status,
                    onChanged: (v) => video.status = v,
                  ),
                  MetaTextField(
                    label: 'Code',
                    value: video.code,
                    onChanged: (v) => video.code = v,
                  ),
                  MetaTextField(
                    label: 'Kodi ID',
                    value: video.kodiId,
                    onChanged: (v) => video.kodiId = v,
                  ),
                  StringListEditor(
                    label: 'Genres',
                    values: video.genres ?? const [],
                    onChanged: (v) =>
                        setState(() => video.genres = v.isEmpty ? null : v),
                  ),
                  StringListEditor(
                    label: 'Tags',
                    values: video.tags ?? const [],
                    onChanged: (v) =>
                        setState(() => video.tags = v.isEmpty ? null : v),
                  ),
              ]),
              MetaSection(title: 'Dates & numbers', children: [
                  MetaIntField(
                    label: 'Year',
                    value: video.year,
                    onChanged: (v) => video.year = v,
                  ),
                  MetaIntField(
                    label: 'Runtime (min)',
                    value: video.runtime,
                    onChanged: (v) => video.runtime = v,
                  ),
                  MetaDoubleField(
                    label: 'User rating',
                    value: video.userrating,
                    onChanged: (v) => video.userrating = v,
                  ),
                  MetaIntField(
                    label: 'Top 250',
                    value: video.top250,
                    onChanged: (v) => video.top250 = v,
                  ),
                  MetaIntField(
                    label: 'Play count',
                    value: video.playcount,
                    onChanged: (v) => video.playcount = v,
                  ),
                  MetaDateField(
                    label: 'Premiered',
                    value: video.premiered,
                    onChanged: (v) => setState(() => video.premiered = v),
                  ),
                  MetaDateField(
                    label: 'Aired',
                    value: video.aired,
                    onChanged: (v) => setState(() => video.aired = v),
                  ),
                  MetaDateField(
                    label: 'Last played',
                    value: video.lastPlayed,
                    onChanged: (v) => setState(() => video.lastPlayed = v),
                  ),
                  MetaDateField(
                    label: 'Date added',
                    value: video.dateAdded,
                    includeTime: true,
                    onChanged: (v) => setState(() => video.dateAdded = v),
                  ),
                  MetaTextField(
                    label: 'Trailer',
                    value: video.trailer,
                    onChanged: (v) => video.trailer = v,
                  ),
              ]),
              MetaSection(title: 'Paths', children: [
                  MetaTextField(
                    label: 'NFO path',
                    value: video.nfoPath,
                    onChanged: (v) => video.nfoPath = v,
                  ),
                  MetaTextField(
                    label: 'Directory path',
                    value: video.directoryPath,
                    onChanged: (v) => video.directoryPath = v,
                  ),
                  MetaTextField(
                    label: 'Video path',
                    value: video.videoPath,
                    onChanged: (v) => video.videoPath = v,
                  ),
              ]),
              MetaSection(title: 'Stream details', children: [
                  MetaTextField(
                    label: 'Video codec',
                    value: video.videoCodec,
                    onChanged: (v) => video.videoCodec = v,
                  ),
                  MetaDoubleField(
                    label: 'Video aspect',
                    value: video.videoAspect,
                    onChanged: (v) => video.videoAspect = v,
                  ),
                  MetaIntField(
                    label: 'Video width',
                    value: video.videoWidth,
                    onChanged: (v) => video.videoWidth = v,
                  ),
                  MetaIntField(
                    label: 'Video height',
                    value: video.videoHeight,
                    onChanged: (v) => video.videoHeight = v,
                  ),
                  MetaIntField(
                    label: 'Duration (seconds)',
                    value: video.durationInSeconds,
                    onChanged: (v) => video.durationInSeconds = v,
                  ),
                  MetaTextField(
                    label: 'Stereo mode',
                    value: video.stereoMode,
                    onChanged: (v) => video.stereoMode = v,
                  ),
                  MetaTextField(
                    label: 'Audio codec',
                    value: video.audioCodec,
                    onChanged: (v) => video.audioCodec = v,
                  ),
                  MetaTextField(
                    label: 'Audio language',
                    value: video.audioLanguage,
                    onChanged: (v) => video.audioLanguage = v,
                  ),
                  MetaIntField(
                    label: 'Audio channels',
                    value: video.audioChannels,
                    onChanged: (v) => video.audioChannels = v,
                  ),
                  MetaTextField(
                    label: 'Subtitle language',
                    value: video.subtitleLanguage,
                    onChanged: (v) => video.subtitleLanguage = v,
                  ),
              ]),
              const SizedBox(height: 16),
              RatingsEditor(
                ratings: _ratings,
                onChanged: (v) => setState(() => _ratings = v),
              ),
              const SizedBox(height: 12),
              ExternalIdsEditor(
                ids: _externalIds,
                onChanged: (v) => setState(() => _externalIds = v),
              ),
              const SizedBox(height: 12),
              CreditsEditor(
                credits: _credits,
                onChanged: (v) => setState(() => _credits = v),
              ),
              const SizedBox(height: 12),
              ArtworkRowsEditor(
                artwork: _artwork,
                onChanged: (v) => setState(() => _artwork = v),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton(
                    onPressed: _busy ? null : _save,
                    child: const Text('Save all'),
                  ),
                  OutlinedButton(
                    onPressed: _busy ? null : _export,
                    child: const Text('Export NFO'),
                  ),
                  OutlinedButton(
                    onPressed: _busy ? null : () => _downloadNfo(video),
                    child: const Text('Download NFO'),
                  ),
                  OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () => _restore(preferOriginal: true),
                    child: const Text('Restore original'),
                  ),
                  OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () => _restore(preferOriginal: false),
                    child: const Text('Restore last export'),
                  ),
                ],
              ),
              if (_status != null) ...[
                const SizedBox(height: 8),
                Text(_status!),
              ],
            ],
          );
        },
      ),
    );
  }
}
