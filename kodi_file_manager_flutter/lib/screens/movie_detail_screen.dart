import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import 'subtitle_editor_screen.dart';

class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen({super.key, required this.movieId});

  final int movieId;

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  late Future<MovieDetail> _future;
  final _titleController = TextEditingController();
  final _plotController = TextEditingController();
  final _taglineController = TextEditingController();
  String? _status;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<MovieDetail> _load() async {
    final detail = await client.nfo.getMovieDetail(widget.movieId);
    _titleController.text = detail.movie.title;
    _plotController.text = detail.movie.plot ?? '';
    _taglineController.text = detail.movie.tagline ?? '';
    return detail;
  }

  void _reload() {
    setState(() {
      _status = null;
      _future = _load();
    });
  }

  Future<void> _save(Movie movie) async {
    movie.title = _titleController.text.trim();
    movie.plot = _plotController.text.trim().isEmpty
        ? null
        : _plotController.text.trim();
    movie.tagline = _taglineController.text.trim().isEmpty
        ? null
        : _taglineController.text.trim();
    await client.nfo.updateMovie(movie);
    setState(() => _status = 'Saved to database');
    _reload();
  }

  Future<void> _export() async {
    final path = await client.nfo.exportNfo(MediaKind.movie, widget.movieId);
    setState(() => _status = 'Exported NFO to $path');
  }

  Future<void> _restore({required bool preferOriginal}) async {
    final path = await client.nfo.restoreNfo(
      MediaKind.movie,
      widget.movieId,
      preferOriginal,
    );
    setState(() => _status = 'Restored NFO to $path');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _plotController.dispose();
    _taglineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movie')),
      body: FutureBuilder<MovieDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final detail = snapshot.data!;
          final movie = detail.movie;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _taglineController,
                decoration: const InputDecoration(labelText: 'Tagline'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _plotController,
                decoration: const InputDecoration(labelText: 'Plot'),
                maxLines: 5,
              ),
              const SizedBox(height: 8),
              Text(
                [
                  if (movie.nfoPath != null) 'NFO: ${movie.nfoPath}',
                  if (movie.year != null) 'Year: ${movie.year}',
                  if (movie.studio != null) 'Studio: ${movie.studio}',
                  if (movie.mpaa != null) 'MPAA: ${movie.mpaa}',
                  if (movie.countries != null && movie.countries!.isNotEmpty)
                    'Country: ${movie.countries!.join(', ')}',
                  '${detail.credits.length} cast/crew · ${detail.artwork.length} artwork',
                ].join('\n'),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton(
                    onPressed: () => _save(movie),
                    child: const Text('Save'),
                  ),
                  OutlinedButton(
                    onPressed: _export,
                    child: const Text('Export NFO'),
                  ),
                  OutlinedButton(
                    onPressed: () => _restore(preferOriginal: true),
                    child: const Text('Restore original'),
                  ),
                  OutlinedButton(
                    onPressed: () => _restore(preferOriginal: false),
                    child: const Text('Restore last export'),
                  ),
                ],
              ),
              if (_status != null) ...[
                const SizedBox(height: 8),
                Text(_status!),
              ],
              const SizedBox(height: 24),
              Text('Cast & crew', style: Theme.of(context).textTheme.titleMedium),
              ...detail.credits.map(
                (c) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(c.person.name),
                  subtitle: Text(
                    [
                      c.credit.role.name,
                      if (c.credit.character != null &&
                          c.credit.character!.isNotEmpty)
                        c.credit.character!,
                    ].join(' · '),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Subtitles',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if (detail.subtitleTracks.isEmpty)
                const Text('No subtitle tracks imported for this movie.'),
              ...detail.subtitleTracks.map(
                (track) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(track.filePath.split('/').last),
                  subtitle: Text(track.language ?? 'unknown language'),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            SubtitleEditorScreen(trackId: track.id!),
                      ),
                    );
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
