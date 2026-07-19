import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../main.dart';

enum MediaPosterKind {
  movie,
  tvShow,
  episode,
  season,
  musicVideo,
  album,
  artist,
}

class MediaPoster extends StatefulWidget {
  const MediaPoster({
    super.key,
    required this.mediaId,
    required this.kind,
    this.season,
    this.hasLocalPoster = false,
    this.width = 40,
    this.height = 60,
    this.placeholderIcon = Icons.movie_outlined,
    this.refreshToken = 0,
  });

  final int mediaId;
  final MediaPosterKind kind;
  /// Required when [kind] is [MediaPosterKind.season] (tvShow id + season).
  final int? season;
  final bool hasLocalPoster;
  final double width;
  final double height;
  final IconData placeholderIcon;
  /// Bump to force a reload after an image is replaced.
  final int refreshToken;

  @override
  State<MediaPoster> createState() => _MediaPosterState();
}

class _MediaPosterState extends State<MediaPoster> {
  Future<Uint8List?>? _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant MediaPoster oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.mediaId != widget.mediaId ||
        oldWidget.kind != widget.kind ||
        oldWidget.season != widget.season ||
        oldWidget.hasLocalPoster != widget.hasLocalPoster ||
        oldWidget.refreshToken != widget.refreshToken) {
      _load();
    }
  }

  void _load() {
    if (!widget.hasLocalPoster) {
      _future = Future.value(null);
      return;
    }
    _future = _fetch().then((data) {
      if (data == null) return null;
      return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    });
  }

  Future<ByteData?> _fetch() {
    switch (widget.kind) {
      case MediaPosterKind.movie:
        return client.nfo.getMoviePosterImage(widget.mediaId);
      case MediaPosterKind.tvShow:
        return client.nfo.getTvShowPosterImage(widget.mediaId);
      case MediaPosterKind.episode:
        return client.nfo.getEpisodeImage(widget.mediaId);
      case MediaPosterKind.season:
        return client.nfo.getSeasonPosterImage(
          widget.mediaId,
          widget.season ?? 0,
        );
      case MediaPosterKind.musicVideo:
        return client.nfo.getMusicVideoPosterImage(widget.mediaId);
      case MediaPosterKind.album:
        return client.nfo.getAlbumPosterImage(widget.mediaId);
      case MediaPosterKind.artist:
        return client.nfo.getArtistPosterImage(widget.mediaId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(4);
    return FutureBuilder<Uint8List?>(
      future: _future,
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (bytes != null && bytes.isNotEmpty) {
          return ClipRRect(
            borderRadius: radius,
            child: Image.memory(
              bytes,
              width: widget.width,
              height: widget.height,
              fit: BoxFit.cover,
            ),
          );
        }
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceVariant,
            borderRadius: radius,
          ),
          child: Icon(
            widget.placeholderIcon,
            size: widget.width * 0.45,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        );
      },
    );
  }
}
