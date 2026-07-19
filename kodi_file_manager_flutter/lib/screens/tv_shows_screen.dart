import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import 'tv_show_detail_screen.dart';

class TvShowsScreen extends StatefulWidget {
  const TvShowsScreen({super.key});

  @override
  State<TvShowsScreen> createState() => _TvShowsScreenState();
}

class _TvShowsScreenState extends State<TvShowsScreen> {
  late Future<List<TvShow>> _future;

  @override
  void initState() {
    super.initState();
    _future = client.nfo.listTvShows();
  }

  void _reload() {
    setState(() {
      _future = client.nfo.listTvShows();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TV Shows'),
        actions: [
          IconButton(onPressed: _reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder<List<TvShow>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final shows = snapshot.data ?? [];
          if (shows.isEmpty) {
            return const Center(
              child: Text('No shows imported yet. Use Library Browser.'),
            );
          }
          return ListView.builder(
            itemCount: shows.length,
            itemBuilder: (context, index) {
              final show = shows[index];
              return ListTile(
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
