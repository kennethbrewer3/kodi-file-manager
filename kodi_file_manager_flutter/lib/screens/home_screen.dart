import 'package:flutter/material.dart';

import 'library_browser_screen.dart';
import 'movies_screen.dart';
import 'people_screen.dart';
import 'tv_shows_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kodi File Manager'),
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
            icon: Icons.folder_open,
            title: 'Library Browser',
            subtitle: 'Configure roots and import .nfo / .srt files',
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
