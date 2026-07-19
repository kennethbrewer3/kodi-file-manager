import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../../main.dart';
import '../../screens/person_profile_screen.dart';
import '../person_avatar.dart';

class EditableCredit {
  EditableCredit({
    required this.personId,
    required this.personName,
    required this.hasLocalImage,
    required this.role,
    this.character,
  });

  final int personId;
  String personName;
  bool hasLocalImage;
  CreditRole role;
  String? character;

  CreditDraft toDraft(int sortOrder) {
    return CreditDraft(
      personId: personId,
      personName: personName,
      role: role,
      character: character,
      sortOrder: sortOrder,
    );
  }
}

List<EditableCredit> editableCreditsFrom(List<CreditWithPerson> credits) {
  return credits
      .map(
        (c) => EditableCredit(
          personId: c.person.id!,
          personName: c.person.name,
          hasLocalImage: c.person.localImagePath != null,
          role: c.credit.role,
          character: c.credit.character,
        ),
      )
      .toList();
}

List<CreditDraft> creditDraftsFromEditable(List<EditableCredit> credits) {
  return [
    for (var i = 0; i < credits.length; i++) credits[i].toDraft(i),
  ];
}

/// Reorderable cast/crew list linked to People entries.
class CreditsEditor extends StatelessWidget {
  const CreditsEditor({
    super.key,
    required this.credits,
    required this.onChanged,
  });

  final List<EditableCredit> credits;
  final ValueChanged<List<EditableCredit>> onChanged;

  Future<void> _addPerson(BuildContext context) async {
    final person = await showDialog<Person>(
      context: context,
      builder: (context) => const _PersonPickerDialog(),
    );
    if (person?.id == null) return;
    if (credits.any((c) => c.personId == person!.id)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${person!.name} is already in the list')),
        );
      }
      return;
    }
    onChanged([
      ...credits,
      EditableCredit(
        personId: person!.id!,
        personName: person.name,
        hasLocalImage: person.localImagePath != null,
        role: CreditRole.actor,
      ),
    ]);
  }

  Future<void> _openPerson(BuildContext context, int index) async {
    final credit = credits[index];
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PersonProfileScreen(personId: credit.personId),
      ),
    );
    try {
      final detail = await client.person.getDetail(credit.personId);
      final next = [...credits];
      next[index] = EditableCredit(
        personId: detail.person.id!,
        personName: detail.person.name,
        hasLocalImage: detail.hasLocalImage,
        role: credit.role,
        character: credit.character,
      );
      onChanged(next);
    } catch (_) {
      // Keep existing row if refresh fails.
    }
  }

  void _update(int index, EditableCredit credit) {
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
            Text('Cast & crew', style: Theme.of(context).textTheme.titleSmall),
            const Spacer(),
            TextButton.icon(
              onPressed: () => _addPerson(context),
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Add person'),
            ),
          ],
        ),
        if (credits.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text('No cast/crew. Add a person from People.'),
          )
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
                key: ValueKey('credit-${credit.personId}'),
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          ReorderableDragStartListener(
                            index: index,
                            child: const Padding(
                              padding: EdgeInsets.only(right: 4),
                              child: Icon(Icons.drag_handle),
                            ),
                          ),
                          InkWell(
                            onTap: () => _openPerson(context, index),
                            borderRadius: BorderRadius.circular(24),
                            child: PersonAvatar(
                              personId: credit.personId,
                              hasLocalImage: credit.hasLocalImage,
                              radius: 22,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: InkWell(
                              onTap: () => _openPerson(context, index),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    credit.personName,
                                    style:
                                        Theme.of(context).textTheme.titleSmall,
                                  ),
                                  Text(
                                    'Edit name & photo in People',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Remove',
                            onPressed: () {
                              final next = [...credits]..removeAt(index);
                              onChanged(next);
                            },
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<CreditRole>(
                        value: credit.role,
                        decoration: const InputDecoration(
                          labelText: 'Role',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        items: CreditRole.values
                            .map(
                              (role) => DropdownMenuItem(
                                value: role,
                                child: Text(_roleLabel(role)),
                              ),
                            )
                            .toList(),
                        onChanged: (role) {
                          if (role == null) return;
                          _update(
                            index,
                            EditableCredit(
                              personId: credit.personId,
                              personName: credit.personName,
                              hasLocalImage: credit.hasLocalImage,
                              role: role,
                              character: credit.character,
                            ),
                          );
                        },
                      ),
                      if (credit.role == CreditRole.actor) ...[
                        const SizedBox(height: 8),
                        TextFormField(
                          key: ValueKey('character-${credit.personId}'),
                          initialValue: credit.character ?? '',
                          decoration: const InputDecoration(
                            labelText: 'Character',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (v) {
                            _update(
                              index,
                              EditableCredit(
                                personId: credit.personId,
                                personName: credit.personName,
                                hasLocalImage: credit.hasLocalImage,
                                role: credit.role,
                                character:
                                    v.trim().isEmpty ? null : v.trim(),
                              ),
                            );
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  String _roleLabel(CreditRole role) {
    switch (role) {
      case CreditRole.actor:
        return 'Actor';
      case CreditRole.director:
        return 'Director';
      case CreditRole.writer:
        return 'Writer';
      case CreditRole.producer:
        return 'Producer';
    }
  }
}

class _PersonPickerDialog extends StatefulWidget {
  const _PersonPickerDialog();

  @override
  State<_PersonPickerDialog> createState() => _PersonPickerDialogState();
}

class _PersonPickerDialogState extends State<_PersonPickerDialog> {
  final _searchController = TextEditingController();
  final _createController = TextEditingController();
  List<Person> _results = [];
  var _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _search('');
  }

  @override
  void dispose() {
    _searchController.dispose();
    _createController.dispose();
    super.dispose();
  }

  Future<void> _search(String query) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final people = await client.person.search(query);
      if (!mounted) return;
      setState(() {
        _results = people;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  Future<void> _create() async {
    final name = _createController.text.trim();
    if (name.isEmpty) return;
    try {
      final person = await client.person.create(name);
      if (!mounted) return;
      Navigator.of(context).pop(person);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add person'),
      content: SizedBox(
        width: 420,
        height: 480,
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Search People',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: _search,
            ),
            const SizedBox(height: 12),
            if (_loading) const LinearProgressIndicator(),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            Expanded(
              child: _loading
                  ? const SizedBox.shrink()
                  : _results.isEmpty
                      ? const Center(child: Text('No people found'))
                      : ListView.builder(
                          itemCount: _results.length,
                          itemBuilder: (context, index) {
                            final person = _results[index];
                            return ListTile(
                              leading: PersonAvatar(
                                personId: person.id!,
                                hasLocalImage: person.localImagePath != null,
                                radius: 18,
                              ),
                              title: Text(person.name),
                              onTap: () => Navigator.of(context).pop(person),
                            );
                          },
                        ),
            ),
            const Divider(),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _createController,
                    decoration: const InputDecoration(
                      labelText: 'Create new person',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _create(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _create,
                  icon: const Icon(Icons.person_add),
                  tooltip: 'Create',
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
