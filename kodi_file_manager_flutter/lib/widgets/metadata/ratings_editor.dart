import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

class RatingsEditor extends StatelessWidget {
  const RatingsEditor({
    super.key,
    required this.ratings,
    required this.onChanged,
  });

  final List<Rating> ratings;
  final ValueChanged<List<Rating>> onChanged;

  void _update(int index, Rating rating) {
    final next = [...ratings];
    next[index] = rating;
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text('Ratings', style: Theme.of(context).textTheme.titleSmall),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                onChanged([
                  ...ratings,
                  Rating(
                    mediaKind: MediaKind.movie,
                    mediaId: 0,
                    name: 'imdb',
                    value: 0,
                    isDefault: ratings.isEmpty,
                  ),
                ]);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        if (ratings.isEmpty) const Text('No ratings'),
        for (var i = 0; i < ratings.length; i++)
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
                          key: ValueKey('rating-name-$i-${ratings[i].name}'),
                          initialValue: ratings[i].name,
                          decoration: const InputDecoration(
                            labelText: 'Name',
                            isDense: true,
                          ),
                          onChanged: (v) =>
                              _update(i, ratings[i].copyWith(name: v)),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          final next = [...ratings]..removeAt(i);
                          onChanged(next);
                        },
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          key: ValueKey('rating-value-$i-${ratings[i].value}'),
                          initialValue: ratings[i].value.toString(),
                          decoration: const InputDecoration(
                            labelText: 'Value',
                            isDense: true,
                          ),
                          onChanged: (v) => _update(
                            i,
                            ratings[i]
                                .copyWith(value: double.tryParse(v) ?? 0),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextFormField(
                          key: ValueKey('rating-votes-$i-${ratings[i].votes}'),
                          initialValue: ratings[i].votes?.toString() ?? '',
                          decoration: const InputDecoration(
                            labelText: 'Votes',
                            isDense: true,
                          ),
                          onChanged: (v) => _update(
                            i,
                            ratings[i].copyWith(
                              votes: v.trim().isEmpty ? null : int.tryParse(v),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextFormField(
                          key: ValueKey('rating-max-$i-${ratings[i].max}'),
                          initialValue: ratings[i].max?.toString() ?? '',
                          decoration: const InputDecoration(
                            labelText: 'Max',
                            isDense: true,
                          ),
                          onChanged: (v) => _update(
                            i,
                            ratings[i].copyWith(
                              max:
                                  v.trim().isEmpty ? null : double.tryParse(v),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: const Text('Default'),
                    value: ratings[i].isDefault,
                    onChanged: (v) {
                      final next = [
                        for (var j = 0; j < ratings.length; j++)
                          ratings[j].copyWith(isDefault: j == i && (v ?? false)),
                      ];
                      onChanged(next);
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
