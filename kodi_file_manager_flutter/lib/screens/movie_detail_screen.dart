import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/create_subtitle_track.dart';
import '../utils/download_file.dart';
import '../utils/nfo_file_name.dart';
import '../widgets/media_image_editor.dart';
import '../widgets/metadata/artwork_rows_editor.dart';
import '../widgets/metadata/credits_editor.dart';
import '../widgets/metadata/external_ids_editor.dart';
import '../widgets/metadata/form_fields.dart';
import '../widgets/metadata/ratings_editor.dart';
import '../widgets/metadata/string_list_editor.dart';
import '../widgets/movie_poster.dart';
import 'subtitle_editor_screen.dart';

class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen({super.key, required this.movieId});

  final int movieId;

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  late Future<MovieDetail> _future;
  Movie? _movie;
  List<Rating> _ratings = [];
  List<ExternalId> _externalIds = [];
  List<EditableCredit> _credits = [];
  List<Artwork> _artwork = [];
  List<SubtitleTrack> _subtitleTracks = [];
  String? _status;
  bool _busy = false;
  int _posterToken = 0;
  int _formEpoch = 0;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<MovieDetail> _load() async {
    final detail = await client.nfo.getMovieDetail(widget.movieId);
    _movie = detail.movie;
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
    final movie = _movie;
    if (movie == null) return;
    if (movie.title.trim().isEmpty) {
      setState(() => _status = 'Title is required');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      await client.nfo.updateMovie(movie);
      await client.nfo.replaceRatings(MediaKind.movie, widget.movieId, _ratings);
      await client.nfo
          .replaceExternalIds(MediaKind.movie, widget.movieId, _externalIds);
      await client.nfo.replaceCredits(
        MediaKind.movie,
        widget.movieId,
        creditDraftsFromEditable(_credits),
      );
      await client.nfo.replaceArtwork(MediaKind.movie, widget.movieId, _artwork);
      setState(() => _status = 'Saved to database');
      _reload();
    } catch (e) {
      setState(() => _status = 'Save failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final path = await client.nfo.exportNfo(MediaKind.movie, widget.movieId);
    setState(() => _status = 'Exported NFO to $path');
  }

  Future<void> _downloadNfo(Movie movie) async {
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final xml = await client.nfo.previewNfoXml(
        MediaKind.movie,
        widget.movieId,
      );
      final fileName = nfoFileName(
        nfoPath: movie.nfoPath,
        title: movie.title,
        fallback: 'movie',
      );
      downloadTextFile(fileName, xml);
      setState(() => _status = 'Downloaded $fileName');
    } catch (e) {
      setState(() => _status = 'Download failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  bool _hasLocalPoster(MovieDetail detail) {
    return detail.artwork.any(
      (art) =>
          art.localImagePath != null &&
          art.aspect.toLowerCase() != 'fanart',
    );
  }

  Future<void> _restore({required bool preferOriginal}) async {
    final path = await client.nfo.restoreNfo(
      MediaKind.movie,
      widget.movieId,
      preferOriginal,
    );
    setState(() => _status = 'Restored NFO to $path');
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movie')),
      body: FutureBuilder<MovieDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              _movie == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError && _movie == null) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final detail = snapshot.data;
          final movie = _movie;
          if (movie == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            key: ValueKey('movie-form-$_formEpoch'),
            children: [
              Center(
                child: MoviePoster(
                  movieId: widget.movieId,
                  hasLocalPoster:
                      detail != null ? _hasLocalPoster(detail) : false,
                  width: 180,
                  height: 270,
                  refreshToken: _posterToken,
                ),
              ),
              const SizedBox(height: 16),
              MediaImageEditor(
                mediaKind: MediaKind.movie,
                mediaId: widget.movieId,
                title: 'Poster',
                onChanged: () {
                  setState(() => _posterToken++);
                  _reload();
                },
              ),
              MetaSection(
                title: 'Core',
                children: [
                  MetaTextField(
                    label: 'Title',
                    value: movie.title,
                    onChanged: (v) => movie.title = v ?? '',
                  ),
                  MetaTextField(
                    label: 'Sort title',
                    value: movie.sortTitle,
                    onChanged: (v) => movie.sortTitle = v,
                  ),
                  MetaTextField(
                    label: 'Original title',
                    value: movie.originalTitle,
                    onChanged: (v) => movie.originalTitle = v,
                  ),
                  MetaTextField(
                    label: 'Tagline',
                    value: movie.tagline,
                    onChanged: (v) => movie.tagline = v,
                  ),
                  MetaTextField(
                    label: 'Plot',
                    value: movie.plot,
                    maxLines: 5,
                    onChanged: (v) => movie.plot = v,
                  ),
                  MetaTextField(
                    label: 'Outline',
                    value: movie.outline,
                    maxLines: 3,
                    onChanged: (v) => movie.outline = v,
                  ),
                ],
              ),
              MetaSection(
                title: 'Classification',
                children: [
                  MetaTextField(
                    label: 'MPAA',
                    value: movie.mpaa,
                    onChanged: (v) => movie.mpaa = v,
                  ),
                  MetaTextField(
                    label: 'Certification',
                    value: movie.certification,
                    onChanged: (v) => movie.certification = v,
                  ),
                  MetaTextField(
                    label: 'Studio',
                    value: movie.studio,
                    onChanged: (v) => movie.studio = v,
                  ),
                  MetaTextField(
                    label: 'Status',
                    value: movie.status,
                    onChanged: (v) => movie.status = v,
                  ),
                  MetaTextField(
                    label: 'Code',
                    value: movie.code,
                    onChanged: (v) => movie.code = v,
                  ),
                  MetaTextField(
                    label: 'Kodi ID',
                    value: movie.kodiId,
                    onChanged: (v) => movie.kodiId = v,
                  ),
                  StringListEditor(
                    label: 'Genres',
                    values: movie.genres ?? const [],
                    onChanged: (v) =>
                        setState(() => movie.genres = v.isEmpty ? null : v),
                  ),
                  StringListEditor(
                    label: 'Countries',
                    values: movie.countries ?? const [],
                    onChanged: (v) =>
                        setState(() => movie.countries = v.isEmpty ? null : v),
                  ),
                  StringListEditor(
                    label: 'Tags',
                    values: movie.tags ?? const [],
                    onChanged: (v) =>
                        setState(() => movie.tags = v.isEmpty ? null : v),
                  ),
                ],
              ),
              MetaSection(
                title: 'Collection / set',
                children: [
                  MetaTextField(
                    label: 'Set name',
                    value: movie.setName,
                    onChanged: (v) => movie.setName = v,
                  ),
                  MetaTextField(
                    label: 'Set overview',
                    value: movie.setOverview,
                    maxLines: 3,
                    onChanged: (v) => movie.setOverview = v,
                  ),
                  MetaTextField(
                    label: 'Set TMDB ID',
                    value: movie.setTmdbId,
                    onChanged: (v) => movie.setTmdbId = v,
                  ),
                ],
              ),
              MetaSection(
                title: 'Dates & numbers',
                children: [
                  MetaIntField(
                    label: 'Year',
                    value: movie.year,
                    onChanged: (v) => movie.year = v,
                  ),
                  MetaIntField(
                    label: 'Runtime (min)',
                    value: movie.runtime,
                    onChanged: (v) => movie.runtime = v,
                  ),
                  MetaDoubleField(
                    label: 'User rating',
                    value: movie.userrating,
                    onChanged: (v) => movie.userrating = v,
                  ),
                  MetaIntField(
                    label: 'Top 250',
                    value: movie.top250,
                    onChanged: (v) => movie.top250 = v,
                  ),
                  MetaIntField(
                    label: 'Play count',
                    value: movie.playcount,
                    onChanged: (v) => movie.playcount = v,
                  ),
                  MetaDateField(
                    label: 'Premiered',
                    value: movie.premiered,
                    onChanged: (v) => setState(() => movie.premiered = v),
                  ),
                  MetaDateField(
                    label: 'Aired',
                    value: movie.aired,
                    onChanged: (v) => setState(() => movie.aired = v),
                  ),
                  MetaDateField(
                    label: 'Last played',
                    value: movie.lastPlayed,
                    onChanged: (v) => setState(() => movie.lastPlayed = v),
                  ),
                  MetaDateField(
                    label: 'Date added',
                    value: movie.dateAdded,
                    includeTime: true,
                    onChanged: (v) => setState(() => movie.dateAdded = v),
                  ),
                  MetaTextField(
                    label: 'Trailer',
                    value: movie.trailer,
                    onChanged: (v) => movie.trailer = v,
                  ),
                ],
              ),
              MetaSection(
                title: 'Paths',
                children: [
                  MetaTextField(
                    label: 'NFO path',
                    value: movie.nfoPath,
                    onChanged: (v) => movie.nfoPath = v,
                  ),
                  MetaTextField(
                    label: 'Directory path',
                    value: movie.directoryPath,
                    onChanged: (v) => movie.directoryPath = v,
                  ),
                  MetaTextField(
                    label: 'Video path',
                    value: movie.videoPath,
                    onChanged: (v) => movie.videoPath = v,
                  ),
                ],
              ),
              MetaSection(
                title: 'Stream details',
                children: [
                  MetaTextField(
                    label: 'Video codec',
                    value: movie.videoCodec,
                    onChanged: (v) => movie.videoCodec = v,
                  ),
                  MetaDoubleField(
                    label: 'Video aspect',
                    value: movie.videoAspect,
                    onChanged: (v) => movie.videoAspect = v,
                  ),
                  MetaIntField(
                    label: 'Video width',
                    value: movie.videoWidth,
                    onChanged: (v) => movie.videoWidth = v,
                  ),
                  MetaIntField(
                    label: 'Video height',
                    value: movie.videoHeight,
                    onChanged: (v) => movie.videoHeight = v,
                  ),
                  MetaIntField(
                    label: 'Duration (seconds)',
                    value: movie.durationInSeconds,
                    onChanged: (v) => movie.durationInSeconds = v,
                  ),
                  MetaTextField(
                    label: 'Stereo mode',
                    value: movie.stereoMode,
                    onChanged: (v) => movie.stereoMode = v,
                  ),
                  MetaTextField(
                    label: 'Audio codec',
                    value: movie.audioCodec,
                    onChanged: (v) => movie.audioCodec = v,
                  ),
                  MetaTextField(
                    label: 'Audio language',
                    value: movie.audioLanguage,
                    onChanged: (v) => movie.audioLanguage = v,
                  ),
                  MetaIntField(
                    label: 'Audio channels',
                    value: movie.audioChannels,
                    onChanged: (v) => movie.audioChannels = v,
                  ),
                  MetaTextField(
                    label: 'Subtitle language',
                    value: movie.subtitleLanguage,
                    onChanged: (v) => movie.subtitleLanguage = v,
                  ),
                ],
              ),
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
                    onPressed: _busy ? null : () => _downloadNfo(movie),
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
                              movieId: widget.movieId,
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
