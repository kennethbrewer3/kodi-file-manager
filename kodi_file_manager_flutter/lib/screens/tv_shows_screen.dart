import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/prompt_title_dialog.dart';
import '../widgets/media_poster.dart';
import 'tv_show_detail_screen.dart';

class TvShowsScreen extends StatefulWidget {
  const TvShowsScreen({super.key});

  @override
  State<TvShowsScreen> createState() => _TvShowsScreenState();
}

class _TvShowsScreenState extends State<TvShowsScreen> {
  late Future<_TvShowsListData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_TvShowsListData> _load() async {
    final shows = await client.nfo.listTvShows();
    final posterIds = await client.nfo.listTvShowIdsWithPoster();
    return _TvShowsListData(
      shows: shows,
      posterIds: posterIds.toSet(),
    );
  }

  void _reload() {
    setState(() {
      _future = _load();
    });
  }

  Future<void> _createBlank() async {
    final title = await promptTitleDialog(
      context,
      title: 'New TV show',
      label: 'Title',
      hint: 'New TV Show',
    );
    if (title == null || !mounted) return;
    try {
      final show = await client.nfo.createBlankTvShow(
        title.isEmpty ? null : title,
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => TvShowDetailScreen(tvShowId: show.id!),
        ),
      );
      _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not create TV show: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TV Shows'),
        actions: [
          IconButton(
            onPressed: _createBlank,
            icon: const Icon(Icons.add),
            tooltip: 'Add TV show',
          ),
          IconButton(onPressed: _reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder<_TvShowsListData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final data = snapshot.data!;
          final shows = data.shows;
          if (shows.isEmpty) {
            return const Center(
              child: Text('No TV shows yet. Tap + to add one.'),
            );
          }
          return ListView.builder(
            itemCount: shows.length,
            itemBuilder: (context, index) {
              final show = shows[index];
              return ListTile(
                leading: MediaPoster(
                  mediaId: show.id!,
                  kind: MediaPosterKind.tvShow,
                  hasLocalPoster: data.posterIds.contains(show.id),
                  placeholderIcon: Icons.tv_outlined,
                ),
                title: Text(show.title),
                subtitle: Text(
                  [
                    if (show.year != null) '${show.year}',
                    if (show.studio != null) show.studio!,
                    if (show.mpaa != null) show.mpaa!,
                  ].join(' · '),
                ),
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TvShowDetailScreen(tvShowId: show.id!),
                    ),
                  );
                  _reload();
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _TvShowsListData {
  const _TvShowsListData({
    required this.shows,
    required this.posterIds,
  });

  final List<TvShow> shows;
  final Set<int> posterIds;
}
