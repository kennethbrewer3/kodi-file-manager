import 'package:flutter/material.dart';

import '../widgets/theme_mode_button.dart';
import 'admin_screen.dart';
import 'albums_screen.dart';
import 'artists_screen.dart';
import 'import_nfo_screen.dart';
import 'library_browser_screen.dart';
import 'movies_screen.dart';
import 'music_videos_screen.dart';
import 'people_screen.dart';
import 'tv_shows_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kodi File Manager'),
        actions: const [
          ThemeModeButton(),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HomeTile(
            icon: Icons.tv,
            title: 'TV Shows',
            subtitle: 'Browse imported shows, edit metadata, export/restore NFO',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const TvShowsScreen()),
            ),
          ),
          _HomeTile(
            icon: Icons.movie,
            title: 'Movies',
            subtitle: 'Browse imported movies, edit metadata, export/restore NFO',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const MoviesScreen()),
            ),
          ),
          _HomeTile(
            icon: Icons.music_video,
            title: 'Music Videos',
            subtitle:
                'Browse imported music videos, edit metadata, export/restore NFO',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const MusicVideosScreen()),
            ),
          ),
          _HomeTile(
            icon: Icons.album,
            title: 'Albums',
            subtitle: 'Browse imported albums, edit metadata, export/restore NFO',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AlbumsScreen()),
            ),
          ),
          _HomeTile(
            icon: Icons.mic,
            title: 'Artists',
            subtitle:
                'Browse imported artists, edit metadata, export/restore NFO',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ArtistsScreen()),
            ),
          ),
          _HomeTile(
            icon: Icons.upload_file,
            title: 'Import',
            subtitle:
                'Scrape TheTVDB URLs, or import .nfo / .srt files into the database',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ImportNfoScreen()),
            ),
          ),
          _HomeTile(
            icon: Icons.folder_open,
            title: 'Library Browser',
            subtitle: 'Browse server media paths and import from disk',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const LibraryBrowserScreen()),
            ),
          ),
          _HomeTile(
            icon: Icons.people,
            title: 'People',
            subtitle: 'Actors and crew stored in the database',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const PeopleScreen()),
            ),
          ),
          _HomeTile(
            icon: Icons.admin_panel_settings,
            title: 'Admin',
            subtitle: 'Clear the database for clean import testing',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AdminScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeTile extends StatelessWidget {
  const _HomeTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      leading: Icon(icon, size: 32),
      title: Text(title, style: Theme.of(context).textTheme.titleMedium),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
