import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/prompt_title_dialog.dart';
import '../widgets/media_poster.dart';
import 'artist_detail_screen.dart';

class ArtistsScreen extends StatefulWidget {
  const ArtistsScreen({super.key});

  @override
  State<ArtistsScreen> createState() => _ArtistsScreenState();
}

class _ArtistsScreenState extends State<ArtistsScreen> {
  late Future<_ArtistsListData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_ArtistsListData> _load() async {
    final artists = await client.nfo.listArtists();
    final posterIds = await client.nfo.listArtistIdsWithPoster();
    return _ArtistsListData(
      artists: artists,
      posterIds: posterIds.toSet(),
    );
  }

  void _reload() {
    setState(() {
      _future = _load();
    });
  }

  Future<void> _createBlank() async {
    final name = await promptTitleDialog(
      context,
      title: 'New artist',
      label: 'Name',
      hint: 'New Artist',
    );
    if (name == null || !mounted) return;
    try {
      final artist = await client.nfo.createBlankArtist(
        name.isEmpty ? null : name,
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ArtistDetailScreen(artistId: artist.id!),
        ),
      );
      _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not create artist: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Artists'),
        actions: [
          IconButton(
            onPressed: _createBlank,
            icon: const Icon(Icons.add),
            tooltip: 'Add artist',
          ),
          IconButton(onPressed: _reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder<_ArtistsListData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final data = snapshot.data!;
          final artists = data.artists;
          if (artists.isEmpty) {
            return const Center(
              child: Text('No artists yet. Tap + to add one.'),
            );
          }
          return ListView.builder(
            itemCount: artists.length,
            itemBuilder: (context, index) {
              final artist = artists[index];
              return ListTile(
                leading: MediaPoster(
                  mediaId: artist.id!,
                  kind: MediaPosterKind.artist,
                  hasLocalPoster: data.posterIds.contains(artist.id),
                  placeholderIcon: Icons.person_outline,
                ),
                title: Text(artist.name),
                subtitle: Text(
                  [
                    if (artist.artistType != null) artist.artistType!,
                    if (artist.gender != null) artist.gender!,
                    if (artist.disambiguation != null) artist.disambiguation!,
                  ].join(' · '),
                ),
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ArtistDetailScreen(artistId: artist.id!),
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

class _ArtistsListData {
  const _ArtistsListData({
    required this.artists,
    required this.posterIds,
  });

  final List<Artist> artists;
  final Set<int> posterIds;
}
