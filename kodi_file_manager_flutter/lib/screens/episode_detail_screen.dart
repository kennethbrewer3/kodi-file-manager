import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/create_subtitle_track.dart';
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
import 'subtitle_editor_screen.dart';

class EpisodeDetailScreen extends StatefulWidget {
  const EpisodeDetailScreen({super.key, required this.episodeId});

  final int episodeId;

  @override
  State<EpisodeDetailScreen> createState() => _EpisodeDetailScreenState();
}

class _EpisodeDetailScreenState extends State<EpisodeDetailScreen> {
  late Future<EpisodeDetail> _future;
  Episode? _episode;
  List<Rating> _ratings = [];
  List<ExternalId> _externalIds = [];
  List<EditableCredit> _credits = [];
  List<Artwork> _artwork = [];
  List<SubtitleTrack> _subtitleTracks = [];
  String? _status;
  bool _busy = false;
  int _imageToken = 0;
  int _formEpoch = 0;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<EpisodeDetail> _load() async {
    final detail = await client.nfo.getEpisodeDetail(widget.episodeId);
    _episode = detail.episode;
    _ratings = [...detail.ratings];
    _externalIds = [...detail.externalIds];
    _credits = editableCreditsFrom(detail.credits);
    _artwork = [...detail.artwork];
    _subtitleTracks = [...detail.subtitleTracks];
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
    final episode = _episode;
    if (episode == null) return;
    if (episode.title.trim().isEmpty) {
      setState(() => _status = 'Title is required');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      await client.nfo.updateEpisode(episode);
      await client.nfo
          .replaceRatings(MediaKind.episode, widget.episodeId, _ratings);
      await client.nfo.replaceExternalIds(
        MediaKind.episode,
        widget.episodeId,
        _externalIds,
      );
      await client.nfo.replaceCredits(
        MediaKind.episode,
        widget.episodeId,
        creditDraftsFromEditable(_credits),
      );
      await client.nfo
          .replaceArtwork(MediaKind.episode, widget.episodeId, _artwork);
      setState(() => _status = 'Saved to database');
      _reload();
    } catch (e) {
      setState(() => _status = 'Save failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final path =
        await client.nfo.exportNfo(MediaKind.episode, widget.episodeId);
    setState(() => _status = 'Exported NFO to $path');
  }

  Future<void> _downloadNfo(Episode episode) async {
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final xml = await client.nfo.previewNfoXml(
        MediaKind.episode,
        widget.episodeId,
      );
      final season = episode.season.toString().padLeft(2, '0');
      final ep = episode.episodeNumber.toString().padLeft(2, '0');
      final fileName = nfoFileName(
        nfoPath: episode.nfoPath,
        title: 'S${season}E${ep} ${episode.title}',
        fallback: 'episode',
      );
      downloadTextFile(fileName, xml);
      setState(() => _status = 'Downloaded $fileName');
    } catch (e) {
      setState(() => _status = 'Download failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore({required bool preferOriginal}) async {
    final path = await client.nfo.restoreNfo(
      MediaKind.episode,
      widget.episodeId,
      preferOriginal,
    );
    setState(() => _status = 'Restored NFO to $path');
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Episode')),
      body: FutureBuilder<EpisodeDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              _episode == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError && _episode == null) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final episode = _episode;
          if (episode == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final hasImage = _artwork.any(
            (art) =>
                art.localImagePath != null &&
                art.aspect.toLowerCase() != 'fanart',
          );

          return ListView(
            padding: const EdgeInsets.all(16),
            key: ValueKey('episode-form-$_formEpoch'),
            children: [
              Center(
                child: MediaPoster(
                  mediaId: widget.episodeId,
                  kind: MediaPosterKind.episode,
                  hasLocalPoster: hasImage,
                  width: 320,
                  height: 180,
                  placeholderIcon: Icons.video_library_outlined,
                  refreshToken: _imageToken,
                ),
              ),
              const SizedBox(height: 16),
              MediaImageEditor(
                mediaKind: MediaKind.episode,
                mediaId: widget.episodeId,
                title: 'Episode image',
                onChanged: () {
                  setState(() => _imageToken++);
                  _reload();
                },
              ),
              MetaSection(title: 'Core', children: [
                  MetaTextField(
                    label: 'Title',
                    value: episode.title,
                    onChanged: (v) => episode.title = v ?? '',
                  ),
                  MetaTextField(
                    label: 'Sort title',
                    value: episode.sortTitle,
                    onChanged: (v) => episode.sortTitle = v,
                  ),
                  MetaTextField(
                    label: 'Show title',
                    value: episode.showTitle,
                    onChanged: (v) => episode.showTitle = v,
                  ),
                  MetaTextField(
                    label: 'Tagline',
                    value: episode.tagline,
                    onChanged: (v) => episode.tagline = v,
                  ),
                  MetaTextField(
                    label: 'Plot',
                    value: episode.plot,
                    maxLines: 5,
                    onChanged: (v) => episode.plot = v,
                  ),
                  MetaTextField(
                    label: 'Outline',
                    value: episode.outline,
                    maxLines: 3,
                    onChanged: (v) => episode.outline = v,
                  ),
              ]),
              MetaSection(title: 'Episode numbers', children: [
                  MetaIntField(
                    label: 'Season',
                    value: episode.season,
                    onChanged: (v) => episode.season = v ?? episode.season,
                  ),
                  MetaIntField(
                    label: 'Episode number',
                    value: episode.episodeNumber,
                    onChanged: (v) => episode.episodeNumber = v ?? episode.episodeNumber,
                  ),
                  MetaIntField(
                    label: 'Display season',
                    value: episode.displaySeason,
                    onChanged: (v) => episode.displaySeason = v,
                  ),
                  MetaIntField(
                    label: 'Display episode',
                    value: episode.displayEpisode,
                    onChanged: (v) => episode.displayEpisode = v,
                  ),
              ]),
              MetaSection(title: 'Classification', children: [
                  MetaTextField(
                    label: 'MPAA',
                    value: episode.mpaa,
                    onChanged: (v) => episode.mpaa = v,
                  ),
                  MetaTextField(
                    label: 'Certification',
                    value: episode.certification,
                    onChanged: (v) => episode.certification = v,
                  ),
                  MetaTextField(
                    label: 'Studio',
                    value: episode.studio,
                    onChanged: (v) => episode.studio = v,
                  ),
                  MetaTextField(
                    label: 'Status',
                    value: episode.status,
                    onChanged: (v) => episode.status = v,
                  ),
                  MetaTextField(
                    label: 'Code',
                    value: episode.code,
                    onChanged: (v) => episode.code = v,
                  ),
                  MetaTextField(
                    label: 'Kodi ID',
                    value: episode.kodiId,
                    onChanged: (v) => episode.kodiId = v,
                  ),
                  StringListEditor(
                    label: 'Genres',
                    values: episode.genres ?? const [],
                    onChanged: (v) =>
                        setState(() => episode.genres = v.isEmpty ? null : v),
                  ),
                  StringListEditor(
                    label: 'Tags',
                    values: episode.tags ?? const [],
                    onChanged: (v) =>
                        setState(() => episode.tags = v.isEmpty ? null : v),
                  ),
              ]),
              MetaSection(title: 'Dates & numbers', children: [
                  MetaIntField(
                    label: 'Year',
                    value: episode.year,
                    onChanged: (v) => episode.year = v,
                  ),
                  MetaIntField(
                    label: 'Runtime (min)',
                    value: episode.runtime,
                    onChanged: (v) => episode.runtime = v,
                  ),
                  MetaDoubleField(
                    label: 'User rating',
                    value: episode.userrating,
                    onChanged: (v) => episode.userrating = v,
                  ),
                  MetaIntField(
                    label: 'Top 250',
                    value: episode.top250,
                    onChanged: (v) => episode.top250 = v,
                  ),
                  MetaIntField(
                    label: 'Play count',
                    value: episode.playcount,
                    onChanged: (v) => episode.playcount = v,
                  ),
                  MetaDateField(
                    label: 'Premiered',
                    value: episode.premiered,
                    onChanged: (v) => setState(() => episode.premiered = v),
                  ),
                  MetaDateField(
                    label: 'Aired',
                    value: episode.aired,
                    onChanged: (v) => setState(() => episode.aired = v),
                  ),
                  MetaDateField(
                    label: 'Last played',
                    value: episode.lastPlayed,
                    onChanged: (v) => setState(() => episode.lastPlayed = v),
                  ),
                  MetaDateField(
                    label: 'Date added',
                    value: episode.dateAdded,
                    includeTime: true,
                    onChanged: (v) => setState(() => episode.dateAdded = v),
                  ),
                  MetaTextField(
                    label: 'Trailer',
                    value: episode.trailer,
                    onChanged: (v) => episode.trailer = v,
                  ),
                  MetaTextField(
                    label: 'Thumb URL',
                    value: episode.thumb,
                    onChanged: (v) => episode.thumb = v,
                  ),
              ]),
              MetaSection(title: 'Paths', children: [
                  MetaTextField(
                    label: 'NFO path',
                    value: episode.nfoPath,
                    onChanged: (v) => episode.nfoPath = v,
                  ),
                  MetaTextField(
                    label: 'Video path',
                    value: episode.videoPath,
                    onChanged: (v) => episode.videoPath = v,
                  ),
              ]),
              MetaSection(title: 'Stream details', children: [
                  MetaTextField(
                    label: 'Video codec',
                    value: episode.videoCodec,
                    onChanged: (v) => episode.videoCodec = v,
                  ),
                  MetaDoubleField(
                    label: 'Video aspect',
                    value: episode.videoAspect,
                    onChanged: (v) => episode.videoAspect = v,
                  ),
                  MetaIntField(
                    label: 'Video width',
                    value: episode.videoWidth,
                    onChanged: (v) => episode.videoWidth = v,
                  ),
                  MetaIntField(
                    label: 'Video height',
                    value: episode.videoHeight,
                    onChanged: (v) => episode.videoHeight = v,
                  ),
                  MetaIntField(
                    label: 'Duration (seconds)',
                    value: episode.durationInSeconds,
                    onChanged: (v) => episode.durationInSeconds = v,
                  ),
                  MetaTextField(
                    label: 'Stereo mode',
                    value: episode.stereoMode,
                    onChanged: (v) => episode.stereoMode = v,
                  ),
                  MetaTextField(
                    label: 'Audio codec',
                    value: episode.audioCodec,
                    onChanged: (v) => episode.audioCodec = v,
                  ),
                  MetaTextField(
                    label: 'Audio language',
                    value: episode.audioLanguage,
                    onChanged: (v) => episode.audioLanguage = v,
                  ),
                  MetaIntField(
                    label: 'Audio channels',
                    value: episode.audioChannels,
                    onChanged: (v) => episode.audioChannels = v,
                  ),
                  MetaTextField(
                    label: 'Subtitle language',
                    value: episode.subtitleLanguage,
                    onChanged: (v) => episode.subtitleLanguage = v,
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
                    onPressed: _busy ? null : () => _downloadNfo(episode),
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
              const SizedBox(height: 24),
              Row(
                children: [
                  Text(
                    'Subtitles',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: _busy
                        ? null
                        : () async {
                            await createAndOpenSubtitleTrack(
                              context,
                              episodeId: widget.episodeId,
                            );
                            _reload();
                          },
                    icon: const Icon(Icons.add),
                    label: const Text('Create'),
                  ),
                ],
              ),
              if (_subtitleTracks.isEmpty)
                const Text('No subtitle tracks yet. Create one to author cues.'),
              ..._subtitleTracks.map(
                (track) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(track.filePath.split('/').last),
                  subtitle: Text(track.language ?? 'unknown language'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            SubtitleEditorScreen(trackId: track.id!),
                      ),
                    );
                    _reload();
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
