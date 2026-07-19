import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/download_file.dart';
import '../utils/nfo_file_name.dart';
import '../utils/prompt_episode_dialog.dart';
import '../widgets/media_image_editor.dart';
import '../widgets/media_poster.dart';
import '../widgets/metadata/artwork_rows_editor.dart';
import '../widgets/metadata/credits_editor.dart';
import '../widgets/metadata/external_ids_editor.dart';
import '../widgets/metadata/form_fields.dart';
import '../widgets/metadata/named_seasons_editor.dart';
import '../widgets/metadata/ratings_editor.dart';
import '../widgets/metadata/string_list_editor.dart';
import 'episode_detail_screen.dart';

class TvShowDetailScreen extends StatefulWidget {
  const TvShowDetailScreen({super.key, required this.tvShowId});

  final int tvShowId;

  @override
  State<TvShowDetailScreen> createState() => _TvShowDetailScreenState();
}

class _TvShowDetailScreenState extends State<TvShowDetailScreen> {
  late Future<_ShowBundle> _future;
  TvShow? _show;
  List<Rating> _ratings = [];
  List<ExternalId> _externalIds = [];
  List<EditableCredit> _credits = [];
  List<Artwork> _artwork = [];
  List<NamedSeason> _namedSeasons = [];
  List<Episode> _episodes = [];
  Set<int> _episodeImageIds = {};
  Set<int> _seasonPosterNumbers = {};
  List<int> _seasonNumbers = [];
  Map<int, String> _seasonNames = {};
  String? _status;
  bool _busy = false;
  int _posterToken = 0;
  final Map<int, int> _seasonPosterTokens = {};
  int _formEpoch = 0;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_ShowBundle> _load() async {
    final detail = await client.nfo.getTvShowDetail(widget.tvShowId);
    final episodes = await client.nfo.listEpisodes(widget.tvShowId);
    final episodeImageIds =
        await client.nfo.listEpisodeIdsWithImage(widget.tvShowId);
    final seasonPosterNumbers =
        await client.nfo.listSeasonNumbersWithPoster(widget.tvShowId);

    _show = detail.tvShow;
    _ratings = [...detail.ratings];
    _externalIds = [...detail.externalIds];
    _credits = editableCreditsFrom(detail.credits);
    _artwork = [...detail.artwork];
    _namedSeasons = [...detail.namedSeasons];
    _episodes = episodes;
    _episodeImageIds = episodeImageIds.toSet();
    _seasonPosterNumbers = seasonPosterNumbers.toSet();
    _seasonNames = {
      for (final s in detail.namedSeasons) s.number: s.name,
    };
    _seasonNumbers = <int>{
      ...episodes.map((e) => e.season),
      ...detail.namedSeasons.map((s) => s.number),
      ...seasonPosterNumbers,
    }.toList()
      ..sort();
    _formEpoch++;

    return _ShowBundle(detail: detail);
  }

  void _reload() {
    setState(() {
      _status = null;
      _future = _load();
    });
  }

  (int season, int episode) _suggestedEpisodeSlot() {
    if (_episodes.isEmpty) return (1, 1);
    final last = _episodes.last;
    return (last.season, last.episodeNumber + 1);
  }

  Future<void> _createEpisode() async {
    final suggested = _suggestedEpisodeSlot();
    final values = await promptEpisodeDialog(
      context,
      initialSeason: suggested.$1,
      initialEpisode: suggested.$2,
    );
    if (values == null || !mounted) return;

    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final episode = await client.nfo.createBlankEpisode(
        widget.tvShowId,
        values.title.isEmpty ? null : values.title,
        values.season,
        values.episodeNumber,
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => EpisodeDetailScreen(episodeId: episode.id!),
        ),
      );
      _reload();
    } catch (e) {
      if (!mounted) return;
      setState(() => _status = 'Could not create episode: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() async {
    final show = _show;
    if (show == null) return;
    if (show.title.trim().isEmpty) {
      setState(() => _status = 'Title is required');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      await client.nfo.updateTvShow(show);
      await client.nfo
          .replaceRatings(MediaKind.tvShow, widget.tvShowId, _ratings);
      await client.nfo.replaceExternalIds(
        MediaKind.tvShow,
        widget.tvShowId,
        _externalIds,
      );
      await client.nfo.replaceCredits(
        MediaKind.tvShow,
        widget.tvShowId,
        creditDraftsFromEditable(_credits),
      );
      await client.nfo
          .replaceArtwork(MediaKind.tvShow, widget.tvShowId, _artwork);
      await client.nfo.replaceNamedSeasons(widget.tvShowId, _namedSeasons);
      setState(() => _status = 'Saved to database');
      _reload();
    } catch (e) {
      setState(() => _status = 'Save failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final path = await client.nfo.exportNfo(MediaKind.tvShow, widget.tvShowId);
    setState(() => _status = 'Exported NFO to $path');
  }

  Future<void> _downloadNfo(TvShow show) async {
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final xml = await client.nfo.previewNfoXml(
        MediaKind.tvShow,
        widget.tvShowId,
      );
      final fileName = nfoFileName(
        nfoPath: show.nfoPath,
        title: show.title,
        fallback: 'tvshow',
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
      MediaKind.tvShow,
      widget.tvShowId,
      preferOriginal,
    );
    setState(
      () => _status = preferOriginal
          ? 'Restored original NFO to $path'
          : 'Restored last export to $path',
    );
    _reload();
  }

  bool _hasLocalPoster(TvShowDetail detail) {
    return detail.artwork.any(
      (art) =>
          art.season == null &&
          art.localImagePath != null &&
          art.aspect.toLowerCase() != 'fanart',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TV Show')),
      body: FutureBuilder<_ShowBundle>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              _show == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError && _show == null) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final show = _show;
          if (show == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final detail = snapshot.data?.detail;

          return ListView(
            padding: const EdgeInsets.all(16),
            key: ValueKey('show-form-$_formEpoch'),
            children: [
              Center(
                child: MediaPoster(
                  mediaId: widget.tvShowId,
                  kind: MediaPosterKind.tvShow,
                  hasLocalPoster:
                      detail != null ? _hasLocalPoster(detail) : false,
                  width: 180,
                  height: 270,
                  placeholderIcon: Icons.tv_outlined,
                  refreshToken: _posterToken,
                ),
              ),
              const SizedBox(height: 16),
              MediaImageEditor(
                mediaKind: MediaKind.tvShow,
                mediaId: widget.tvShowId,
                title: 'Show poster',
                onChanged: () {
                  setState(() => _posterToken++);
                  _reload();
                },
              ),
              MetaSection(title: 'Core', children: [
                  MetaTextField(
                    label: 'Title',
                    value: show.title,
                    onChanged: (v) => show.title = v ?? '',
                  ),
                  MetaTextField(
                    label: 'Sort title',
                    value: show.sortTitle,
                    onChanged: (v) => show.sortTitle = v,
                  ),
                  MetaTextField(
                    label: 'Original title',
                    value: show.originalTitle,
                    onChanged: (v) => show.originalTitle = v,
                  ),
                  MetaTextField(
                    label: 'Show title',
                    value: show.showTitle,
                    onChanged: (v) => show.showTitle = v,
                  ),
                  MetaTextField(
                    label: 'Tagline',
                    value: show.tagline,
                    onChanged: (v) => show.tagline = v,
                  ),
                  MetaTextField(
                    label: 'Plot',
                    value: show.plot,
                    maxLines: 5,
                    onChanged: (v) => show.plot = v,
                  ),
                  MetaTextField(
                    label: 'Outline',
                    value: show.outline,
                    maxLines: 3,
                    onChanged: (v) => show.outline = v,
                  ),
              ]),
              MetaSection(title: 'Classification', children: [
                  MetaTextField(
                    label: 'MPAA',
                    value: show.mpaa,
                    onChanged: (v) => show.mpaa = v,
                  ),
                  MetaTextField(
                    label: 'Certification',
                    value: show.certification,
                    onChanged: (v) => show.certification = v,
                  ),
                  MetaTextField(
                    label: 'Studio',
                    value: show.studio,
                    onChanged: (v) => show.studio = v,
                  ),
                  MetaTextField(
                    label: 'Status',
                    value: show.status,
                    onChanged: (v) => show.status = v,
                  ),
                  MetaTextField(
                    label: 'Code',
                    value: show.code,
                    onChanged: (v) => show.code = v,
                  ),
                  MetaTextField(
                    label: 'Kodi ID',
                    value: show.kodiId,
                    onChanged: (v) => show.kodiId = v,
                  ),
                  StringListEditor(
                    label: 'Genres',
                    values: show.genres ?? const [],
                    onChanged: (v) =>
                        setState(() => show.genres = v.isEmpty ? null : v),
                  ),
                  StringListEditor(
                    label: 'Tags',
                    values: show.tags ?? const [],
                    onChanged: (v) =>
                        setState(() => show.tags = v.isEmpty ? null : v),
                  ),
              ]),
              MetaSection(title: 'Counts & display', children: [
                  MetaIntField(
                    label: 'Season count',
                    value: show.seasonCount,
                    onChanged: (v) => show.seasonCount = v,
                  ),
                  MetaIntField(
                    label: 'Episode count',
                    value: show.episodeCount,
                    onChanged: (v) => show.episodeCount = v,
                  ),
                  MetaIntField(
                    label: 'Display season',
                    value: show.displaySeason,
                    onChanged: (v) => show.displaySeason = v,
                  ),
                  MetaIntField(
                    label: 'Display episode',
                    value: show.displayEpisode,
                    onChanged: (v) => show.displayEpisode = v,
                  ),
                  MetaIntField(
                    label: 'Year',
                    value: show.year,
                    onChanged: (v) => show.year = v,
                  ),
                  MetaIntField(
                    label: 'Runtime (min)',
                    value: show.runtime,
                    onChanged: (v) => show.runtime = v,
                  ),
                  MetaDoubleField(
                    label: 'User rating',
                    value: show.userrating,
                    onChanged: (v) => show.userrating = v,
                  ),
                  MetaIntField(
                    label: 'Top 250',
                    value: show.top250,
                    onChanged: (v) => show.top250 = v,
                  ),
                  MetaIntField(
                    label: 'Play count',
                    value: show.playcount,
                    onChanged: (v) => show.playcount = v,
                  ),
                  MetaDateField(
                    label: 'Premiered',
                    value: show.premiered,
                    onChanged: (v) => setState(() => show.premiered = v),
                  ),
                  MetaDateField(
                    label: 'Aired',
                    value: show.aired,
                    onChanged: (v) => setState(() => show.aired = v),
                  ),
                  MetaDateField(
                    label: 'Last played',
                    value: show.lastPlayed,
                    onChanged: (v) => setState(() => show.lastPlayed = v),
                  ),
                  MetaDateField(
                    label: 'Date added',
                    value: show.dateAdded,
                    includeTime: true,
                    onChanged: (v) => setState(() => show.dateAdded = v),
                  ),
                  MetaTextField(
                    label: 'Trailer',
                    value: show.trailer,
                    onChanged: (v) => show.trailer = v,
                  ),
              ]),
              MetaSection(title: 'Episode guide & paths', children: [
                  MetaTextField(
                    label: 'Episode guide URL',
                    value: show.episodeGuideUrl,
                    onChanged: (v) => show.episodeGuideUrl = v,
                  ),
                  MetaTextField(
                    label: 'Episode guide cache',
                    value: show.episodeGuideCache,
                    onChanged: (v) => show.episodeGuideCache = v,
                  ),
                  MetaTextField(
                    label: 'NFO path',
                    value: show.nfoPath,
                    onChanged: (v) => show.nfoPath = v,
                  ),
                  MetaTextField(
                    label: 'Directory path',
                    value: show.directoryPath,
                    onChanged: (v) => show.directoryPath = v,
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
              NamedSeasonsEditor(
                seasons: _namedSeasons,
                onChanged: (v) => setState(() => _namedSeasons = v),
              ),
              const SizedBox(height: 12),
              CreditsEditor(
                credits: _credits,
                onChanged: (v) => setState(() => _credits = v),
              ),
              const SizedBox(height: 12),
              ArtworkRowsEditor(
                artwork: _artwork,
                showSeason: true,
                onChanged: (v) => setState(() => _artwork = v),
              ),
              if (_seasonNumbers.isNotEmpty) ...[
                const SizedBox(height: 24),
                Text(
                  'Season posters',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                ..._seasonNumbers.map((season) {
                  final name = _seasonNames[season];
                  final label = name == null || name.trim().isEmpty
                      ? 'Season $season'
                      : 'Season $season · $name';
                  final token = _seasonPosterTokens[season] ?? 0;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MediaPoster(
                              mediaId: widget.tvShowId,
                              kind: MediaPosterKind.season,
                              season: season,
                              hasLocalPoster:
                                  _seasonPosterNumbers.contains(season),
                              width: 80,
                              height: 120,
                              placeholderIcon: Icons.folder_outlined,
                              refreshToken: token,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                label,
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        MediaImageEditor(
                          mediaKind: MediaKind.tvShow,
                          mediaId: widget.tvShowId,
                          season: season,
                          title: 'Season $season poster',
                          onChanged: () {
                            setState(() {
                              _seasonPosterTokens[season] = token + 1;
                            });
                            _reload();
                          },
                        ),
                      ],
                    ),
                  );
                }),
              ],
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
                    onPressed: _busy ? null : () => _downloadNfo(show),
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
                  Expanded(
                    child: Text(
                      'Episodes',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _busy ? null : _createEpisode,
                    icon: const Icon(Icons.add),
                    label: const Text('Add episode'),
                  ),
                ],
              ),
              if (_episodes.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text('No episodes yet. Add one to enter metadata.'),
                ),
              ..._episodes.map(
                (ep) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: MediaPoster(
                    mediaId: ep.id!,
                    kind: MediaPosterKind.episode,
                    hasLocalPoster: _episodeImageIds.contains(ep.id),
                    width: 64,
                    height: 36,
                    placeholderIcon: Icons.video_library_outlined,
                  ),
                  title: Text(
                    'S${ep.season.toString().padLeft(2, '0')}E${ep.episodeNumber.toString().padLeft(2, '0')} · ${ep.title}',
                  ),
                  onTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            EpisodeDetailScreen(episodeId: ep.id!),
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

class _ShowBundle {
  _ShowBundle({required this.detail});

  final TvShowDetail detail;
}
