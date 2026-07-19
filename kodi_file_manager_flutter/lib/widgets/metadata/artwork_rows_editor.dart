import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../../main.dart';

class ArtworkRowsEditor extends StatelessWidget {
  const ArtworkRowsEditor({
    super.key,
    required this.artwork,
    required this.onChanged,
    this.showSeason = false,
  });

  final List<Artwork> artwork;
  final ValueChanged<List<Artwork>> onChanged;
  /// Season is only meaningful for TV show artwork (e.g. season posters).
  final bool showSeason;

  void _update(int index, Artwork art) {
    final next = [...artwork];
    next[index] = showSeason ? art : art.copyWith(season: null);
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text('Artwork URLs', style: Theme.of(context).textTheme.titleSmall),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                onChanged([
                  ...artwork,
                  Artwork(
                    mediaKind: MediaKind.movie,
                    mediaId: 0,
                    aspect: 'poster',
                    url: '',
                    sortOrder: artwork.length,
                  ),
                ]);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        if (artwork.isEmpty) const Text('No artwork rows'),
        for (var i = 0; i < artwork.length; i++)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ArtworkThumb(artwork: artwork[i]),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                key: ValueKey(
                                  'art-aspect-$i-${artwork[i].aspect}',
                                ),
                                initialValue: artwork[i].aspect,
                                decoration: const InputDecoration(
                                  labelText: 'Aspect',
                                  hintText: 'poster / fanart / thumb',
                                  isDense: true,
                                ),
                                onChanged: (v) => _update(
                                  i,
                                  artwork[i].copyWith(aspect: v),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                final next = [...artwork]..removeAt(i);
                                onChanged(next);
                              },
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                        TextFormField(
                          key: ValueKey('art-url-$i-${artwork[i].url}'),
                          initialValue: artwork[i].url,
                          decoration: const InputDecoration(
                            labelText: 'URL',
                            isDense: true,
                          ),
                          onChanged: (v) =>
                              _update(i, artwork[i].copyWith(url: v)),
                        ),
                        if (showSeason)
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  key: ValueKey(
                                    'art-type-$i-${artwork[i].type}',
                                  ),
                                  initialValue: artwork[i].type ?? '',
                                  decoration: const InputDecoration(
                                    labelText: 'Type',
                                    isDense: true,
                                  ),
                                  onChanged: (v) => _update(
                                    i,
                                    artwork[i].copyWith(
                                      type: v.trim().isEmpty
                                          ? null
                                          : v.trim(),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextFormField(
                                  key: ValueKey(
                                    'art-season-$i-${artwork[i].season}',
                                  ),
                                  initialValue:
                                      artwork[i].season?.toString() ?? '',
                                  decoration: const InputDecoration(
                                    labelText: 'Season',
                                    isDense: true,
                                  ),
                                  onChanged: (v) => _update(
                                    i,
                                    artwork[i].copyWith(
                                      season: v.trim().isEmpty
                                          ? null
                                          : int.tryParse(v),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        else
                          TextFormField(
                            key: ValueKey('art-type-$i-${artwork[i].type}'),
                            initialValue: artwork[i].type ?? '',
                            decoration: const InputDecoration(
                              labelText: 'Type',
                              isDense: true,
                            ),
                            onChanged: (v) => _update(
                              i,
                              artwork[i].copyWith(
                                type: v.trim().isEmpty ? null : v.trim(),
                                season: null,
                              ),
                            ),
                          ),
                        TextFormField(
                          key: ValueKey(
                            'art-preview-$i-${artwork[i].preview}',
                          ),
                          initialValue: artwork[i].preview ?? '',
                          decoration: const InputDecoration(
                            labelText: 'Preview URL',
                            isDense: true,
                          ),
                          onChanged: (v) => _update(
                            i,
                            artwork[i].copyWith(
                              preview:
                                  v.trim().isEmpty ? null : v.trim(),
                            ),
                          ),
                        ),
                        if (artwork[i].localImagePath != null)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Local file cached',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _ArtworkThumb extends StatefulWidget {
  const _ArtworkThumb({required this.artwork});

  final Artwork artwork;

  @override
  State<_ArtworkThumb> createState() => _ArtworkThumbState();
}

class _ArtworkThumbState extends State<_ArtworkThumb> {
  Future<ImageProvider?>? _future;

  @override
  void initState() {
    super.initState();
    _future = _resolve();
  }

  @override
  void didUpdateWidget(covariant _ArtworkThumb oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.artwork.id != widget.artwork.id ||
        oldWidget.artwork.url != widget.artwork.url ||
        oldWidget.artwork.preview != widget.artwork.preview ||
        oldWidget.artwork.localImagePath != widget.artwork.localImagePath) {
      _future = _resolve();
    }
  }

  Future<ImageProvider?> _resolve() async {
    final art = widget.artwork;
    if (art.id != null && art.localImagePath != null) {
      try {
        final data = await client.nfo.getArtworkImage(art.id!);
        if (data != null && data.lengthInBytes > 0) {
          return MemoryImage(
            data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
          );
        }
      } catch (_) {
        // Fall through to remote URL.
      }
    }

    final url = art.url.trim();
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return NetworkImage(url);
    }
    final preview = art.preview?.trim() ?? '';
    if (preview.startsWith('http://') || preview.startsWith('https://')) {
      return NetworkImage(preview);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        width: 72,
        height: 108,
        child: FutureBuilder<ImageProvider?>(
          future: _future,
          builder: (context, snapshot) {
            final provider = snapshot.data;
            if (provider == null) {
              return ColoredBox(
                color: scheme.surfaceVariant,
                child: Icon(
                  Icons.image_outlined,
                  color: scheme.onSurfaceVariant,
                ),
              );
            }
            return Image(
              image: provider,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => ColoredBox(
                color: scheme.surfaceVariant,
                child: Icon(
                  Icons.broken_image_outlined,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
