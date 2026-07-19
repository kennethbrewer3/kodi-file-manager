import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

class NamedSeasonsEditor extends StatelessWidget {
  const NamedSeasonsEditor({
    super.key,
    required this.seasons,
    required this.onChanged,
  });

  final List<NamedSeason> seasons;
  final ValueChanged<List<NamedSeason>> onChanged;

  void _update(int index, NamedSeason season) {
    final next = [...seasons];
    next[index] = season;
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text('Named seasons', style: Theme.of(context).textTheme.titleSmall),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                onChanged([
                  ...seasons,
                  NamedSeason(tvShowId: 0, number: seasons.length + 1, name: ''),
                ]);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        if (seasons.isEmpty) const Text('No named seasons'),
        for (var i = 0; i < seasons.length; i++)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  SizedBox(
                    width: 80,
                    child: TextFormField(
                      key: ValueKey('season-num-$i-${seasons[i].number}'),
                      initialValue: seasons[i].number.toString(),
                      decoration: const InputDecoration(
                        labelText: 'No.',
                        isDense: true,
                      ),
                      onChanged: (v) => _update(
                        i,
                        seasons[i].copyWith(number: int.tryParse(v) ?? 0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      key: ValueKey('season-name-$i-${seasons[i].name}'),
                      initialValue: seasons[i].name,
                      decoration: const InputDecoration(
                        labelText: 'Name',
                        isDense: true,
                      ),
                      onChanged: (v) =>
                          _update(i, seasons[i].copyWith(name: v)),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      final next = [...seasons]..removeAt(i);
                      onChanged(next);
                    },
                    icon: const Icon(Icons.delete_outline),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
