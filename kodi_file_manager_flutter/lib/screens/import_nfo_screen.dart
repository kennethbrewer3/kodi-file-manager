import 'dart:convert';

import 'package:cross_file/cross_file.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';

class ImportNfoScreen extends StatefulWidget {
  const ImportNfoScreen({super.key});

  @override
  State<ImportNfoScreen> createState() => _ImportNfoScreenState();
}

class _ImportNfoScreenState extends State<ImportNfoScreen> {
  DropzoneViewController? _webDropController;
  var _dragging = false;
  var _importing = false;
  ImportBatchResult? _lastResult;
  String? _error;
  final _tvdbUrlController = TextEditingController();
  String? _tvdbStatus;

  @override
  void dispose() {
    _tvdbUrlController.dispose();
    super.dispose();
  }

  Future<void> _importTvdbUrl() async {
    final url = _tvdbUrlController.text.trim();
    if (url.isEmpty || _importing) return;

    setState(() {
      _importing = true;
      _error = null;
      _tvdbStatus = null;
      _lastResult = null;
    });

    try {
      final result = await client.nfo.importFromTvdbUrl(url);
      setState(() {
        _tvdbStatus =
            '${result.message}: ${result.title} (${result.mediaKind.name})'
            '${result.episodeCount > 0 ? ' · ${result.episodeCount} episodes' : ''}';
        _importing = false;
      });
    } catch (e) {
      setState(() {
        _error = '$e';
        _importing = false;
      });
    }
  }

  Future<void> _pickFiles() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: const ['nfo', 'xml', 'srt'],
      withData: true,
    );
    if (result == null) return;

    final files = <XFile>[];
    for (final file in result.files) {
      if (file.bytes != null) {
        files.add(XFile.fromData(file.bytes!, name: file.name));
      } else if (file.path != null) {
        files.add(XFile(file.path!, name: file.name));
      }
    }
    await _importFiles(files);
  }

  Future<void> _importFiles(List<XFile> files) async {
    if (files.isEmpty || _importing) return;

    setState(() {
      _importing = true;
      _error = null;
      _lastResult = null;
    });

    try {
      final nfoUploads = <NfoUpload>[];
      final srtUploads = <SrtUpload>[];

      for (final file in files) {
        final lower = file.name.toLowerCase();
        final bytes = await file.readAsBytes();
        final content = utf8.decode(bytes, allowMalformed: true);
        if (lower.endsWith('.nfo') || lower.endsWith('.xml')) {
          nfoUploads.add(NfoUpload(fileName: file.name, content: content));
        } else if (lower.endsWith('.srt')) {
          srtUploads.add(SrtUpload(fileName: file.name, content: content));
        }
      }

      if (nfoUploads.isEmpty && srtUploads.isEmpty) {
        setState(() {
          _error = 'No .nfo or .srt files found in the selection.';
          _importing = false;
        });
        return;
      }

      final items = <ImportItemResult>[];
      var successCount = 0;
      var failureCount = 0;

      if (nfoUploads.isNotEmpty) {
        final nfoBatch = await client.nfo.importNfoBatch(nfoUploads);
        items.addAll(nfoBatch.items);
        successCount += nfoBatch.successCount;
        failureCount += nfoBatch.failureCount;
      }

      // Import subtitles after NFOs so basename matching can find the media.
      if (srtUploads.isNotEmpty) {
        final srtBatch = await client.subtitle.importSrtBatch(srtUploads);
        items.addAll(srtBatch.items);
        successCount += srtBatch.successCount;
        failureCount += srtBatch.failureCount;
      }

      setState(() {
        _lastResult = ImportBatchResult(
          items: items,
          successCount: successCount,
          failureCount: failureCount,
        );
        _importing = false;
      });
    } catch (e) {
      setState(() {
        _error = '$e';
        _importing = false;
      });
    }
  }

  Future<void> _onWebDrop(List<DropzoneFileInterface> events) async {
    final controller = _webDropController;
    if (controller == null) return;

    final files = <XFile>[];
    for (final event in events) {
      final name = event.name;
      final data = await controller.getFileData(event);
      files.add(XFile.fromData(data, name: name));
    }
    await _importFiles(files);
  }

  String _itemSubtitle(ImportItemResult item) {
    if (!item.success) return item.error ?? 'Failed';
    final result = item.result!;
    final kind = result.mediaKind.name;
    final lower = item.fileName.toLowerCase();
    if (lower.endsWith('.srt')) {
      return 'Subtitles → $kind: ${result.title}';
    }
    return '$kind: ${result.title}'
        '${result.created ? ' (new)' : ' (updated)'}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Import')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Scrape from TheTVDB',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Paste a series or movie URL (e.g. thetvdb.com/series/... or '
              '/movies/...). Requires TVDB_API_KEY on the server.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _tvdbUrlController,
                    decoration: const InputDecoration(
                      labelText: 'TVDB URL',
                      hintText: 'https://www.thetvdb.com/series/...',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onSubmitted: (_) => _importTvdbUrl(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: _importing ? null : _importTvdbUrl,
                  icon: const Icon(Icons.cloud_download),
                  label: const Text('Scrape'),
                ),
              ],
            ),
            if (_tvdbStatus != null) ...[
              const SizedBox(height: 8),
              Text(_tvdbStatus!),
            ],
            const SizedBox(height: 20),
            Text(
              'Import NFO / SRT files',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Drop .nfo and .srt files here or choose files. NFOs are imported '
              'first, then subtitles are matched by filename '
              '(Movie.nfo + Movie.srt or Movie.en.srt). '
              'TV show NFOs are imported before episode NFOs.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Expanded(
              flex: 2,
              child: _buildDropArea(context),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _importing ? null : _pickFiles,
              icon: const Icon(Icons.folder_open),
              label: const Text('Choose NFO / SRT files'),
            ),
            if (_importing) ...[
              const SizedBox(height: 16),
              const LinearProgressIndicator(),
              const SizedBox(height: 8),
              const Text('Importing…'),
            ],
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (_lastResult != null) ...[
              const SizedBox(height: 16),
              Text(
                'Imported ${_lastResult!.successCount} · '
                'Failed ${_lastResult!.failureCount}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Expanded(
                flex: 3,
                child: ListView.builder(
                  itemCount: _lastResult!.items.length,
                  itemBuilder: (context, index) {
                    final item = _lastResult!.items[index];
                    return ListTile(
                      dense: true,
                      leading: Icon(
                        item.success ? Icons.check_circle : Icons.error,
                        color: item.success ? Colors.green : Colors.red,
                      ),
                      title: Text(item.fileName),
                      subtitle: Text(_itemSubtitle(item)),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDropArea(BuildContext context) {
    final borderColor = _dragging
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).dividerColor;

    final child = DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 2),
        borderRadius: BorderRadius.circular(12),
        color: _dragging
            ? Theme.of(context).colorScheme.primary.withOpacity(0.08)
            : Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.35),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.upload_file,
              size: 48,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              _dragging ? 'Drop to import' : 'Drag & drop .nfo / .srt files',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Bulk import supported',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );

    if (kIsWeb) {
      return Stack(
        children: [
          child,
          DropzoneView(
            operation: DragOperation.copy,
            cursor: CursorType.grab,
            onCreated: (controller) => _webDropController = controller,
            onHover: () => setState(() => _dragging = true),
            onLeave: () => setState(() => _dragging = false),
            onDropFiles: (files) async {
              setState(() => _dragging = false);
              if (files != null) {
                await _onWebDrop(files);
              }
            },
          ),
        ],
      );
    }

    return DropTarget(
      onDragEntered: (_) => setState(() => _dragging = true),
      onDragExited: (_) => setState(() => _dragging = false),
      onDragDone: (detail) async {
        setState(() => _dragging = false);
        await _importFiles(detail.files);
      },
      child: child,
    );
  }
}
