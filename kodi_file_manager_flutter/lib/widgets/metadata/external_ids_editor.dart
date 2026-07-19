import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

class ExternalIdsEditor extends StatelessWidget {
  const ExternalIdsEditor({
    super.key,
    required this.ids,
    required this.onChanged,
  });

  final List<ExternalId> ids;
  final ValueChanged<List<ExternalId>> onChanged;

  void _update(int index, ExternalId id) {
    final next = [...ids];
    next[index] = id;
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text('External IDs', style: Theme.of(context).textTheme.titleSmall),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                onChanged([
                  ...ids,
                  ExternalId(
                    mediaKind: MediaKind.movie,
                    mediaId: 0,
                    type: 'imdb',
                    value: '',
                    isDefault: ids.isEmpty,
                  ),
                ]);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        if (ids.isEmpty) const Text('No external IDs'),
        for (var i = 0; i < ids.length; i++)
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
                          key: ValueKey('id-type-$i-${ids[i].type}'),
                          initialValue: ids[i].type,
                          decoration: const InputDecoration(
                            labelText: 'Type',
                            hintText: 'imdb / tmdb / tvdb',
                            isDense: true,
                          ),
                          onChanged: (v) =>
                              _update(i, ids[i].copyWith(type: v)),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          final next = [...ids]..removeAt(i);
                          onChanged(next);
                        },
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                  TextFormField(
                    key: ValueKey('id-value-$i-${ids[i].value}'),
                    initialValue: ids[i].value,
                    decoration: const InputDecoration(
                      labelText: 'Value',
                      isDense: true,
                    ),
                    onChanged: (v) => _update(i, ids[i].copyWith(value: v)),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: const Text('Default'),
                    value: ids[i].isDefault,
                    onChanged: (v) {
                      onChanged([
                        for (var j = 0; j < ids.length; j++)
                          ids[j].copyWith(isDefault: j == i && (v ?? false)),
                      ]);
                    },
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
