import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';

class LibraryBrowserScreen extends StatefulWidget {
  const LibraryBrowserScreen({super.key});

  @override
  State<LibraryBrowserScreen> createState() => _LibraryBrowserScreenState();
}

class _LibraryBrowserScreenState extends State<LibraryBrowserScreen> {
  List<LibraryRoot> _roots = [];
  String? _currentPath;
  List<FileEntry> _entries = [];
  String? _status;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    setState(() {
      _loading = true;
      _status = null;
    });
    try {
      _roots = await client.library.listRoots();
      if (_roots.isNotEmpty) {
        _currentPath = _roots.first.path;
        _entries = await client.library.listDirectory(_currentPath!);
      }
    } catch (e) {
      _status = '$e';
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _openPath(String path) async {
    setState(() {
      _loading = true;
      _status = null;
    });
    try {
      _currentPath = path;
      _entries = await client.library.listDirectory(path);
    } catch (e) {
      _status = '$e';
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _addRoot() async {
    final nameController = TextEditingController(text: 'Media');
    final pathController = TextEditingController(text: '/media');
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add library root'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: pathController,
              decoration: const InputDecoration(
                labelText: 'Absolute path on server',
                helperText:
                    'Docker: use /media (host path from MEDIA_PATH in .env)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (ok != true) return;
    try {
      await client.library.addRoot(
        nameController.text.trim(),
        pathController.text.trim(),
        null,
      );
      await _bootstrap();
    } catch (e) {
      setState(() => _status = '$e');
    }
  }

  Future<void> _importNfo(String path) async {
    try {
      final result = await client.nfo.importNfo(path);
      setState(() {
        _status =
            '${result.created ? 'Imported' : 'Updated'} ${result.mediaKind.name}: ${result.title}';
      });
    } catch (e) {
      setState(() => _status = '$e');
    }
  }

  Future<void> _importSrt(String path) async {
    try {
      final detail = await client.subtitle.importSrt(path, null, null, null);
      setState(() {
        _status =
            'Imported SRT with ${detail.cues.length} cues: ${detail.track.filePath}';
      });
    } catch (e) {
      setState(() => _status = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library Browser'),
        actions: [
          IconButton(
            onPressed: _addRoot,
            icon: const Icon(Icons.create_new_folder),
            tooltip: 'Add library root',
          ),
          IconButton(
            onPressed: _bootstrap,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_roots.isNotEmpty)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: _roots
                          .map(
                            (root) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(root.name),
                                selected: _currentPath == root.path ||
                                    (_currentPath?.startsWith(root.path) ??
                                        false),
                                onSelected: (_) => _openPath(root.path),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                if (_currentPath != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      _currentPath!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                if (_status != null)
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(_status!),
                  ),
                if (_roots.isEmpty)
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Add a library root pointing at a path the server can read.',
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: _entries.length,
                      itemBuilder: (context, index) {
                        final entry = _entries[index];
                        final lower = entry.name.toLowerCase();
                        final isNfo = lower.endsWith('.nfo');
                        final isSrt = lower.endsWith('.srt');
                        return ListTile(
                          leading: Icon(
                            entry.isDirectory
                                ? Icons.folder
                                : isNfo
                                    ? Icons.movie_filter
                                    : isSrt
                                        ? Icons.subtitles
                                        : Icons.insert_drive_file,
                          ),
                          title: Text(entry.name),
                          subtitle: entry.isDirectory
                              ? null
                              : Text('${entry.sizeBytes ?? 0} bytes'),
                          onTap: entry.isDirectory
                              ? () => _openPath(entry.path)
                              : null,
                          trailing: entry.isDirectory
                              ? null
                              : isNfo
                                  ? TextButton(
                                      onPressed: () => _importNfo(entry.path),
                                      child: const Text('Import NFO'),
                                    )
                                  : isSrt
                                      ? TextButton(
                                          onPressed: () =>
                                              _importSrt(entry.path),
                                          child: const Text('Import SRT'),
                                        )
                                      : null,
                        );
                      },
                    ),
                  ),
              ],
            ),
    );
  }
}
