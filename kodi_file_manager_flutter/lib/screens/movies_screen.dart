import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/prompt_title_dialog.dart';
import '../widgets/movie_poster.dart';
import 'movie_detail_screen.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  late Future<_MoviesListData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_MoviesListData> _load() async {
    final movies = await client.nfo.listMovies();
    final posterIds = await client.nfo.listMovieIdsWithPoster();
    return _MoviesListData(
      movies: movies,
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
      title: 'New movie',
      label: 'Title',
      hint: 'New Movie',
    );
    if (title == null || !mounted) return;
    try {
      final movie = await client.nfo.createBlankMovie(
        title.isEmpty ? null : title,
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => MovieDetailScreen(movieId: movie.id!),
        ),
      );
      _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not create movie: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies'),
        actions: [
          IconButton(
            onPressed: _createBlank,
            icon: const Icon(Icons.add),
            tooltip: 'Add movie',
          ),
          IconButton(onPressed: _reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder<_MoviesListData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final data = snapshot.data!;
          final movies = data.movies;
          if (movies.isEmpty) {
            return const Center(
              child: Text('No movies yet. Tap + to add one.'),
            );
          }
          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return ListTile(
                leading: MoviePoster(
                  movieId: movie.id!,
                  hasLocalPoster: data.posterIds.contains(movie.id),
                ),
                title: Text(movie.title),
                subtitle: Text(
                  [
                    if (movie.year != null) '${movie.year}',
                    if (movie.studio != null) movie.studio!,
                    if (movie.mpaa != null) movie.mpaa!,
                  ].join(' · '),
                ),
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MovieDetailScreen(movieId: movie.id!),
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

class _MoviesListData {
  const _MoviesListData({
    required this.movies,
    required this.posterIds,
  });

  final List<Movie> movies;
  final Set<int> posterIds;
}
