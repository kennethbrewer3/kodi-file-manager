import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

class AlbumArtistCreditsEditor extends StatelessWidget {
  const AlbumArtistCreditsEditor({
    super.key,
    required this.credits,
    required this.onChanged,
  });

  final List<AlbumArtistCreditDraft> credits;
  final ValueChanged<List<AlbumArtistCreditDraft>> onChanged;

  void _update(int index, AlbumArtistCreditDraft credit) {
    final next = [...credits];
    next[index] = credit;
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              'Album artists',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                onChanged([
                  ...credits,
                  AlbumArtistCreditDraft(
                    artistName: '',
                    sortOrder: credits.length,
                  ),
                ]);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        if (credits.isEmpty)
          const Text('No album artists')
        else
          ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            itemCount: credits.length,
            onReorder: (oldIndex, newIndex) {
              final next = [...credits];
              if (newIndex > oldIndex) newIndex -= 1;
              final item = next.removeAt(oldIndex);
              next.insert(newIndex, item);
              onChanged(next);
            },
            itemBuilder: (context, index) {
              final credit = credits[index];
              return Card(
                key: ValueKey('album-artist-$index-${credit.artistName}'),
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ReorderableDragStartListener(
                            index: index,
                            child: const Icon(Icons.drag_handle),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {
                              final next = [...credits]..removeAt(index);
                              onChanged(next);
                            },
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                      TextFormField(
                        key: ValueKey('artist-name-$index'),
                        initialValue: credit.artistName,
                        decoration: const InputDecoration(
                          labelText: 'Artist',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        onChanged: (v) => _update(
                          index,
                          AlbumArtistCreditDraft(
                            artistName: v,
                            musicBrainzArtistId: credit.musicBrainzArtistId,
                            sortOrder: index,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        key: ValueKey('artist-mbid-$index'),
                        initialValue: credit.musicBrainzArtistId ?? '',
                        decoration: const InputDecoration(
                          labelText: 'MusicBrainz Artist ID',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        onChanged: (v) => _update(
                          index,
                          AlbumArtistCreditDraft(
                            artistName: credit.artistName,
                            musicBrainzArtistId:
                                v.trim().isEmpty ? null : v.trim(),
                            sortOrder: index,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

List<AlbumArtistCreditDraft> albumArtistDraftsFrom(
  List<AlbumArtistCredit> credits,
) {
  return credits
      .map(
        (c) => AlbumArtistCreditDraft(
          artistName: c.artistName,
          musicBrainzArtistId: c.musicBrainzArtistId,
          sortOrder: c.sortOrder,
        ),
      )
      .toList();
}
