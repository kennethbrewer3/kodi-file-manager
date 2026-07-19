import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/prompt_title_dialog.dart';
import '../widgets/media_poster.dart';
import 'album_detail_screen.dart';

class AlbumsScreen extends StatefulWidget {
  const AlbumsScreen({super.key});

  @override
  State<AlbumsScreen> createState() => _AlbumsScreenState();
}

class _AlbumsScreenState extends State<AlbumsScreen> {
  late Future<_AlbumsListData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_AlbumsListData> _load() async {
    final albums = await client.nfo.listAlbums();
    final posterIds = await client.nfo.listAlbumIdsWithPoster();
    return _AlbumsListData(
      albums: albums,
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
      title: 'New album',
      label: 'Title',
      hint: 'New Album',
    );
    if (title == null || !mounted) return;
    try {
      final album = await client.nfo.createBlankAlbum(
        title.isEmpty ? null : title,
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => AlbumDetailScreen(albumId: album.id!),
        ),
      );
      _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not create album: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Albums'),
        actions: [
          IconButton(
            onPressed: _createBlank,
            icon: const Icon(Icons.add),
            tooltip: 'Add album',
          ),
          IconButton(onPressed: _reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder<_AlbumsListData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final data = snapshot.data!;
          final albums = data.albums;
          if (albums.isEmpty) {
            return const Center(
              child: Text('No albums yet. Tap + to add one.'),
            );
          }
          return ListView.builder(
            itemCount: albums.length,
            itemBuilder: (context, index) {
              final album = albums[index];
              return ListTile(
                leading: MediaPoster(
                  mediaId: album.id!,
                  kind: MediaPosterKind.album,
                  hasLocalPoster: data.posterIds.contains(album.id),
                  placeholderIcon: Icons.album_outlined,
                ),
                title: Text(album.title),
                subtitle: Text(
                  [
                    if (album.label != null) album.label!,
                    if (album.year != null) '${album.year}',
                    if (album.albumType != null) album.albumType!,
                  ].join(' · '),
                ),
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => AlbumDetailScreen(albumId: album.id!),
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

class _AlbumsListData {
  const _AlbumsListData({
    required this.albums,
    required this.posterIds,
  });

  final List<Album> albums;
  final Set<int> posterIds;
}
