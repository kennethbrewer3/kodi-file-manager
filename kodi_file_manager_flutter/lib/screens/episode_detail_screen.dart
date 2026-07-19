import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import 'subtitle_editor_screen.dart';

class EpisodeDetailScreen extends StatefulWidget {
  const EpisodeDetailScreen({super.key, required this.episodeId});

  final int episodeId;

  @override
  State<EpisodeDetailScreen> createState() => _EpisodeDetailScreenState();
}

class _EpisodeDetailScreenState extends State<EpisodeDetailScreen> {
  late Future<EpisodeDetail> _future;
  final _titleController = TextEditingController();
  final _plotController = TextEditingController();
  String? _status;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<EpisodeDetail> _load() async {
    final detail = await client.nfo.getEpisodeDetail(widget.episodeId);
    _titleController.text = detail.episode.title;
    _plotController.text = detail.episode.plot ?? '';
    return detail;
  }

  void _reload() {
    setState(() {
      _status = null;
      _future = _load();
    });
  }

  Future<void> _save(Episode episode) async {
    episode.title = _titleController.text.trim();
    episode.plot = _plotController.text.trim().isEmpty
        ? null
        : _plotController.text.trim();
    await client.nfo.updateEpisode(episode);
    setState(() => _status = 'Saved to database');
    _reload();
  }

  Future<void> _export() async {
    final path =
        await client.nfo.exportNfo(MediaKind.episode, widget.episodeId);
    setState(() => _status = 'Exported NFO to $path');
  }

  Future<void> _restore({required bool preferOriginal}) async {
    final path = await client.nfo.restoreNfo(
      MediaKind.episode,
      widget.episodeId,
      preferOriginal,
    );
    setState(() => _status = 'Restored NFO to $path');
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
      appBar: AppBar(title: const Text('Episode')),
      body: FutureBuilder<EpisodeDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final detail = snapshot.data!;
          final episode = detail.episode;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'S${episode.season.toString().padLeft(2, '0')}E${episode.episodeNumber.toString().padLeft(2, '0')}',
                style: Theme.of(context).textTheme.labelLarge,
              ),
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
                  if (episode.nfoPath != null) 'NFO: ${episode.nfoPath}',
                  if (episode.runtime != null) 'Runtime: ${episode.runtime} min',
                ].join('\n'),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton(
                    onPressed: () => _save(episode),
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
                const Text('No subtitle tracks imported for this episode.'),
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
