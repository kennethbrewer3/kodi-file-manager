import 'package:flutter/material.dart';

import 'media_poster.dart';

/// Convenience wrapper for movie posters.
class MoviePoster extends StatelessWidget {
  const MoviePoster({
    super.key,
    required this.movieId,
    this.hasLocalPoster = false,
    this.width = 40,
    this.height = 60,
    this.refreshToken = 0,
  });

  final int movieId;
  final bool hasLocalPoster;
  final double width;
  final double height;
  final int refreshToken;

  @override
  Widget build(BuildContext context) {
    return MediaPoster(
      mediaId: movieId,
      kind: MediaPosterKind.movie,
      hasLocalPoster: hasLocalPoster,
      width: width,
      height: height,
      placeholderIcon: Icons.movie_outlined,
      refreshToken: refreshToken,
    );
  }
}
