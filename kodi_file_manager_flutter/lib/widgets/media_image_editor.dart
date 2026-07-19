import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';

/// URL + file upload controls for replacing a movie/show/episode/season image.
class MediaImageEditor extends StatefulWidget {
  const MediaImageEditor({
    super.key,
    required this.mediaKind,
    required this.mediaId,
    this.season,
    this.title = 'Image',
    required this.onChanged,
  });

  final MediaKind mediaKind;
  final int mediaId;
  final int? season;
  final String title;
  final VoidCallback onChanged;

  @override
  State<MediaImageEditor> createState() => _MediaImageEditorState();
}

class _MediaImageEditorState extends State<MediaImageEditor> {
  final _urlController = TextEditingController();
  var _busy = false;
  String? _status;

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _applyUrl() async {
    final url = _urlController.text.trim();
    if (url.isEmpty) {
      setState(() => _status = 'Enter an image URL');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      await client.nfo.setMediaImageFromUrl(
        widget.mediaKind,
        widget.mediaId,
        url,
        widget.season,
      );
      setState(() => _status = 'Image updated from URL');
      widget.onChanged();
    } catch (e) {
      setState(() => _status = 'Failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _upload() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;
    final file = result.files.first;
    final bytes = file.bytes;
    if (bytes == null || bytes.isEmpty) {
      setState(() => _status = 'Could not read selected image');
      return;
    }

    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final contentType = file.extension == null
          ? 'image/jpeg'
          : 'image/${file.extension!.toLowerCase()}';
      await client.nfo.uploadMediaImage(
        widget.mediaKind,
        widget.mediaId,
        ByteData.sublistView(bytes),
        file.name,
        contentType,
        widget.season,
      );
      setState(() => _status = 'Image uploaded');
      widget.onChanged();
    } catch (e) {
      setState(() => _status = 'Failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        TextField(
          controller: _urlController,
          enabled: !_busy,
          decoration: const InputDecoration(
            labelText: 'Image URL',
            hintText: 'https://…',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton.icon(
              onPressed: _busy ? null : _applyUrl,
              icon: const Icon(Icons.link),
              label: const Text('Use URL'),
            ),
            OutlinedButton.icon(
              onPressed: _busy ? null : _upload,
              icon: const Icon(Icons.upload),
              label: const Text('Upload image'),
            ),
          ],
        ),
        if (_busy) ...[
          const SizedBox(height: 12),
          const LinearProgressIndicator(),
        ],
        if (_status != null) ...[
          const SizedBox(height: 8),
          Text(_status!),
        ],
      ],
    );
  }
}
