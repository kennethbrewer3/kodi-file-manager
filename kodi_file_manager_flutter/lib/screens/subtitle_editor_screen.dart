import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../utils/download_file.dart';
import '../utils/srt_timing.dart';

class SubtitleEditorScreen extends StatefulWidget {
  const SubtitleEditorScreen({super.key, required this.trackId});

  final int trackId;

  @override
  State<SubtitleEditorScreen> createState() => _SubtitleEditorScreenState();
}

class _SubtitleEditorScreenState extends State<SubtitleEditorScreen> {
  final _scrollController = ScrollController();
  final List<_CueDraft> _cues = [];
  SubtitleTrack? _track;
  var _loading = true;
  var _busy = false;
  String? _error;
  String? _status;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final detail = await client.subtitle.getTrack(widget.trackId);
      _disposeCues();
      _track = detail.track;
      _cues.addAll(detail.cues.map(_CueDraft.fromCue));
      if (_cues.isEmpty) {
        _cues.add(_CueDraft.empty(startMs: 0));
      }
      setState(() {
        _loading = false;
        _status = null;
      });
    } catch (e) {
      setState(() {
        _loading = false;
        _error = '$e';
      });
    }
  }

  void _disposeCues() {
    for (final cue in _cues) {
      cue.dispose();
    }
    _cues.clear();
  }

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _status = null;
      _error = null;
    });
    try {
      await _persistCues();
      setState(() => _status = 'Saved ${_cues.length} cues');
    } catch (e) {
      setState(() => _error = '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _persistCues() async {
    final cues = _buildCuesForSave();
    final detail = await client.subtitle.saveCues(widget.trackId, cues);
    _disposeCues();
    _track = detail.track;
    _cues.addAll(detail.cues.map(_CueDraft.fromCue));
    if (_cues.isEmpty) {
      _cues.add(_CueDraft.empty(startMs: 0));
    }
  }

  List<SubtitleCue> _buildCuesForSave() {
    final cues = <SubtitleCue>[];
    for (var i = 0; i < _cues.length; i++) {
      final draft = _cues[i];
      final start = parseSrtTimestamp(draft.startController.text);
      final end = parseSrtTimestamp(draft.endController.text);
      if (start == null || end == null) {
        throw FormatException(
          'Cue ${i + 1}: use timestamp format HH:MM:SS,mmm',
        );
      }
      if (end <= start) {
        throw FormatException('Cue ${i + 1}: end must be after start');
      }
      cues.add(
        SubtitleCue(
          trackId: widget.trackId,
          index: i + 1,
          startMs: start,
          endMs: end,
          text: draft.textController.text,
        ),
      );
    }
    return cues;
  }

  Future<void> _export() async {
    setState(() {
      _busy = true;
      _status = null;
      _error = null;
    });
    try {
      await _persistCues();
      final path = await client.subtitle.exportSrt(widget.trackId);
      setState(() => _status = 'Exported SRT to $path');
    } catch (e) {
      setState(() => _error = '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _download() async {
    setState(() {
      _busy = true;
      _status = null;
      _error = null;
    });
    try {
      final cues = _buildCuesForSave();
      final content = buildSrtContent([
        for (final cue in cues)
          (startMs: cue.startMs, endMs: cue.endMs, text: cue.text),
      ]);
      final fileName = _track?.filePath.split('/').last ?? 'subtitles.srt';
      downloadTextFile(fileName, content, mimeType: 'application/x-subrip');
      setState(() => _status = 'Downloaded $fileName');
    } catch (e) {
      setState(() => _error = '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importFromUrl() async {
    final urlController = TextEditingController();
    final url = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Import from URL'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Paste a direct link to an .srt file or a .zip that contains '
                'one (for example an OpenSubtitles download link).',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: urlController,
                decoration: const InputDecoration(
                  labelText: 'Subtitle URL',
                  hintText: 'https://…/file.srt',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.url,
                autofocus: true,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.of(context).pop(urlController.text.trim()),
              child: const Text('Import'),
            ),
          ],
        );
      },
    );
    urlController.dispose();
    if (url == null || url.isEmpty || !mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Replace current cues?'),
        content: const Text(
          'Importing from a URL will replace all cues currently in this track.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Replace'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      _busy = true;
      _status = null;
      _error = null;
    });
    try {
      final detail = await client.subtitle.importFromUrl(widget.trackId, url);
      _disposeCues();
      _track = detail.track;
      _cues.addAll(detail.cues.map(_CueDraft.fromCue));
      if (_cues.isEmpty) {
        _cues.add(_CueDraft.empty(startMs: 0));
      }
      setState(
        () => _status = 'Imported ${detail.cues.length} cues from URL',
      );
    } catch (e) {
      setState(() => _error = '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _addCue({int? afterIndex}) {
    final insertAt = afterIndex == null ? _cues.length : afterIndex + 1;
    final previousEnd = insertAt > 0
        ? parseSrtTimestamp(_cues[insertAt - 1].endController.text) ?? 0
        : 0;
    final nextStart = insertAt < _cues.length
        ? parseSrtTimestamp(_cues[insertAt].startController.text)
        : null;
    final startMs = previousEnd;
    final endMs = nextStart != null && nextStart > startMs + 500
        ? startMs + ((nextStart - startMs) ~/ 2)
        : startMs + 2000;
    setState(() {
      _cues.insert(insertAt, _CueDraft.empty(startMs: startMs, endMs: endMs));
      _status = null;
    });
  }

  void _removeCue(int index) {
    setState(() {
      _cues.removeAt(index).dispose();
      if (_cues.isEmpty) {
        _cues.add(_CueDraft.empty(startMs: 0));
      }
      _status = null;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _disposeCues();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final trackLabel = _track?.filePath.split('/').last ?? 'Subtitle track';
    return Scaffold(
      appBar: AppBar(
        title: Text(trackLabel),
        actions: [
          IconButton(
            tooltip: 'Import from URL',
            onPressed: _busy || _loading ? null : _importFromUrl,
            icon: const Icon(Icons.link),
          ),
          IconButton(
            tooltip: 'Save',
            onPressed: _busy || _loading ? null : _save,
            icon: const Icon(Icons.save),
          ),
          IconButton(
            tooltip: 'Download SRT',
            onPressed: _busy || _loading ? null : _download,
            icon: const Icon(Icons.download),
          ),
          IconButton(
            tooltip: 'Export to library',
            onPressed: _busy || _loading ? null : _export,
            icon: const Icon(Icons.upload_file),
          ),
        ],
      ),
      floatingActionButton: _loading
          ? null
          : FloatingActionButton.extended(
              onPressed: _busy ? null : () => _addCue(),
              icon: const Icon(Icons.add),
              label: const Text('Add cue'),
            ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null && _cues.isEmpty
              ? Center(child: Text('Error: $_error'))
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          [
                            if (_track?.language != null)
                              'Language: ${_track!.language}',
                            '${_cues.length} cue${_cues.length == 1 ? '' : 's'}',
                            'Edit text and timestamps (HH:MM:SS,mmm)',
                          ].join(' · '),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ),
                    if (_status != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(_status!),
                        ),
                      ),
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            _error!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                      ),
                    Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                        itemCount: _cues.length,
                        itemBuilder: (context, index) {
                          return _CueEditorCard(
                            index: index,
                            cue: _cues[index],
                            enabled: !_busy,
                            onAddAfter: () => _addCue(afterIndex: index),
                            onRemove: () => _removeCue(index),
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }
}

class _CueDraft {
  _CueDraft({
    required this.startController,
    required this.endController,
    required this.textController,
  });

  factory _CueDraft.fromCue(SubtitleCue cue) {
    return _CueDraft(
      startController: TextEditingController(
        text: formatSrtTimestamp(cue.startMs),
      ),
      endController: TextEditingController(
        text: formatSrtTimestamp(cue.endMs),
      ),
      textController: TextEditingController(text: cue.text),
    );
  }

  factory _CueDraft.empty({required int startMs, int? endMs}) {
    final end = endMs ?? startMs + 2000;
    return _CueDraft(
      startController: TextEditingController(
        text: formatSrtTimestamp(startMs),
      ),
      endController: TextEditingController(text: formatSrtTimestamp(end)),
      textController: TextEditingController(),
    );
  }

  final TextEditingController startController;
  final TextEditingController endController;
  final TextEditingController textController;

  void dispose() {
    startController.dispose();
    endController.dispose();
    textController.dispose();
  }
}

class _CueEditorCard extends StatelessWidget {
  const _CueEditorCard({
    required this.index,
    required this.cue,
    required this.enabled,
    required this.onAddAfter,
    required this.onRemove,
  });

  final int index;
  final _CueDraft cue;
  final bool enabled;
  final VoidCallback onAddAfter;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  '#${index + 1}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Add cue after',
                  onPressed: enabled ? onAddAfter : null,
                  icon: const Icon(Icons.add_circle_outline),
                ),
                IconButton(
                  tooltip: 'Remove cue',
                  onPressed: enabled ? onRemove : null,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: cue.startController,
                    enabled: enabled,
                    decoration: const InputDecoration(
                      labelText: 'Start',
                      hintText: '00:00:00,000',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text('→'),
                ),
                Expanded(
                  child: TextField(
                    controller: cue.endController,
                    enabled: enabled,
                    decoration: const InputDecoration(
                      labelText: 'End',
                      hintText: '00:00:02,000',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: cue.textController,
              enabled: enabled,
              maxLines: null,
              minLines: 2,
              decoration: const InputDecoration(
                labelText: 'Subtitle text',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
