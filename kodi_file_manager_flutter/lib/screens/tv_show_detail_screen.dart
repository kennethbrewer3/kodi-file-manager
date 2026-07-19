import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import 'episode_detail_screen.dart';

class TvShowDetailScreen extends StatefulWidget {
  const TvShowDetailScreen({super.key, required this.tvShowId});

  final int tvShowId;

  @override
  State<TvShowDetailScreen> createState() => _TvShowDetailScreenState();
}

class _TvShowDetailScreenState extends State<TvShowDetailScreen> {
  late Future<_ShowBundle> _future;
  final _titleController = TextEditingController();
  final _plotController = TextEditingController();
  String? _status;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_ShowBundle> _load() async {
    final detail = await client.nfo.getTvShowDetail(widget.tvShowId);
    final episodes = await client.nfo.listEpisodes(widget.tvShowId);
    _titleController.text = detail.tvShow.title;
    _plotController.text = detail.tvShow.plot ?? '';
    return _ShowBundle(detail: detail, episodes: episodes);
  }

  void _reload() {
    setState(() {
      _status = null;
      _future = _load();
    });
  }

  Future<void> _save(TvShow show) async {
    show.title = _titleController.text.trim();
    show.plot = _plotController.text.trim().isEmpty
        ? null
        : _plotController.text.trim();
    await client.nfo.updateTvShow(show);
    setState(() => _status = 'Saved to database');
    _reload();
  }

  Future<void> _export() async {
    final path = await client.nfo.exportNfo(MediaKind.tvShow, widget.tvShowId);
    setState(() => _status = 'Exported NFO to $path');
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
  }

  @override
  void dispose() {
    _titleController.dispose();
    _plotController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TV Show')),
      body: FutureBuilder<_ShowBundle>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final bundle = snapshot.data!;
          final detail = bundle.detail;
          final show = detail.tvShow;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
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
                  if (show.nfoPath != null) 'NFO: ${show.nfoPath}',
                  if (show.studio != null) 'Studio: ${show.studio}',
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
                    onPressed: () => _save(show),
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
              Text('Episodes', style: Theme.of(context).textTheme.titleMedium),
              ...bundle.episodes.map(
                (ep) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'S${ep.season.toString().padLeft(2, '0')}E${ep.episodeNumber.toString().padLeft(2, '0')} · ${ep.title}',
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            EpisodeDetailScreen(episodeId: ep.id!),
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

class _ShowBundle {
  _ShowBundle({required this.detail, required this.episodes});

  final TvShowDetail detail;
  final List<Episode> episodes;
}
