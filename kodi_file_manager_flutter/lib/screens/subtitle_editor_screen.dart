import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';

class SubtitleEditorScreen extends StatefulWidget {
  const SubtitleEditorScreen({super.key, required this.trackId});

  final int trackId;

  @override
  State<SubtitleEditorScreen> createState() => _SubtitleEditorScreenState();
}

class _SubtitleEditorScreenState extends State<SubtitleEditorScreen> {
  late Future<SubtitleTrackDetail> _future;
  final Map<int, TextEditingController> _controllers = {};
  String? _status;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<SubtitleTrackDetail> _load() async {
    final detail = await client.subtitle.getTrack(widget.trackId);
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();
    for (final cue in detail.cues) {
      _controllers[cue.id!] = TextEditingController(text: cue.text);
    }
    return detail;
  }

  Future<void> _save(SubtitleTrackDetail detail) async {
    final cues = detail.cues.map((cue) {
      cue.text = _controllers[cue.id!]?.text ?? cue.text;
      return cue;
    }).toList();
    await client.subtitle.saveCues(widget.trackId, cues);
    setState(() => _status = 'Saved cues to database');
  }

  Future<void> _export() async {
    final path = await client.subtitle.exportSrt(widget.trackId);
    setState(() => _status = 'Wrote SRT to $path');
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  String _formatMs(int ms) {
    final totalSeconds = ms ~/ 1000;
    final s = totalSeconds % 60;
    final m = (totalSeconds ~/ 60) % 60;
    final h = totalSeconds ~/ 3600;
    final millis = ms % 1000;
    return '${h.toString().padLeft(2, '0')}:'
        '${m.toString().padLeft(2, '0')}:'
        '${s.toString().padLeft(2, '0')},'
        '${millis.toString().padLeft(3, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subtitle Editor'),
        actions: [
          IconButton(
            onPressed: () async {
              final detail = await _future;
              await _save(detail);
            },
            icon: const Icon(Icons.save),
          ),
          IconButton(
            onPressed: _export,
            icon: const Icon(Icons.upload_file),
          ),
        ],
      ),
      body: FutureBuilder<SubtitleTrackDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final detail = snapshot.data!;
          return Column(
            children: [
              if (_status != null)
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(_status!),
                ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: detail.cues.length,
                  itemBuilder: (context, index) {
                    final cue = detail.cues[index];
                    final controller = _controllers[cue.id!]!;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '#${cue.index}  ${_formatMs(cue.startMs)} → ${_formatMs(cue.endMs)}',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          TextField(
                            controller: controller,
                            maxLines: null,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
