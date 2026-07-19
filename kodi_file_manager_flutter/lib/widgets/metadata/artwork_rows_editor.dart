import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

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
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          key: ValueKey('art-aspect-$i-${artwork[i].aspect}'),
                          initialValue: artwork[i].aspect,
                          decoration: const InputDecoration(
                            labelText: 'Aspect',
                            hintText: 'poster / fanart / thumb',
                            isDense: true,
                          ),
                          onChanged: (v) =>
                              _update(i, artwork[i].copyWith(aspect: v)),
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
                    onChanged: (v) => _update(i, artwork[i].copyWith(url: v)),
                  ),
                  if (showSeason)
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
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
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            key: ValueKey('art-season-$i-${artwork[i].season}'),
                            initialValue: artwork[i].season?.toString() ?? '',
                            decoration: const InputDecoration(
                              labelText: 'Season',
                              isDense: true,
                            ),
                            onChanged: (v) => _update(
                              i,
                              artwork[i].copyWith(
                                season:
                                    v.trim().isEmpty ? null : int.tryParse(v),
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
                    key: ValueKey('art-preview-$i-${artwork[i].preview}'),
                    initialValue: artwork[i].preview ?? '',
                    decoration: const InputDecoration(
                      labelText: 'Preview URL',
                      isDense: true,
                    ),
                    onChanged: (v) => _update(
                      i,
                      artwork[i].copyWith(
                        preview: v.trim().isEmpty ? null : v.trim(),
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
          ),
      ],
    );
  }
}
