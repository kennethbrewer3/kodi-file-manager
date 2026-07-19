import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/prompt_title_dialog.dart';
import '../widgets/media_poster.dart';
import 'music_video_detail_screen.dart';

class MusicVideosScreen extends StatefulWidget {
  const MusicVideosScreen({super.key});

  @override
  State<MusicVideosScreen> createState() => _MusicVideosScreenState();
}

class _MusicVideosScreenState extends State<MusicVideosScreen> {
  late Future<_MusicVideosListData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_MusicVideosListData> _load() async {
    final videos = await client.nfo.listMusicVideos();
    final posterIds = await client.nfo.listMusicVideoIdsWithPoster();
    return _MusicVideosListData(
      videos: videos,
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
      title: 'New music video',
      label: 'Title',
      hint: 'New Music Video',
    );
    if (title == null || !mounted) return;
    try {
      final video = await client.nfo.createBlankMusicVideo(
        title.isEmpty ? null : title,
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => MusicVideoDetailScreen(musicVideoId: video.id!),
        ),
      );
      _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not create music video: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Music Videos'),
        actions: [
          IconButton(
            onPressed: _createBlank,
            icon: const Icon(Icons.add),
            tooltip: 'Add music video',
          ),
          IconButton(onPressed: _reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder<_MusicVideosListData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final data = snapshot.data!;
          final videos = data.videos;
          if (videos.isEmpty) {
            return const Center(
              child: Text('No music videos yet. Tap + to add one.'),
            );
          }
          return ListView.builder(
            itemCount: videos.length,
            itemBuilder: (context, index) {
              final video = videos[index];
              return ListTile(
                leading: MediaPoster(
                  mediaId: video.id!,
                  kind: MediaPosterKind.musicVideo,
                  hasLocalPoster: data.posterIds.contains(video.id),
                  placeholderIcon: Icons.music_video_outlined,
                ),
                title: Text(video.title),
                subtitle: Text(
                  [
                    if (video.artists != null && video.artists!.isNotEmpty)
                      video.artists!.join(', '),
                    if (video.year != null) '${video.year}',
                    if (video.album != null) video.album!,
                  ].join(' · '),
                ),
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          MusicVideoDetailScreen(musicVideoId: video.id!),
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

class _MusicVideosListData {
  const _MusicVideosListData({
    required this.videos,
    required this.posterIds,
  });

  final List<MusicVideo> videos;
  final Set<int> posterIds;
}
