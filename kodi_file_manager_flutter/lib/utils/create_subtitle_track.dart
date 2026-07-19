import 'package:flutter/material.dart';

import '../main.dart';
import '../screens/subtitle_editor_screen.dart';

/// Prompts for an optional language, creates a track, and opens the editor.
Future<void> createAndOpenSubtitleTrack(
  BuildContext context, {
  int? movieId,
  int? episodeId,
}) async {
  final languageController = TextEditingController(text: 'en');
  final language = await showDialog<String?>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Create subtitles'),
        content: TextField(
          controller: languageController,
          decoration: const InputDecoration(
            labelText: 'Language code (optional)',
            hintText: 'en',
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(languageController.text.trim()),
            child: const Text('Create'),
          ),
        ],
      );
    },
  );
  languageController.dispose();
  if (language == null || !context.mounted) return;

  final detail = await client.subtitle.createTrack(
    movieId,
    episodeId,
    language.isEmpty ? null : language,
  );
  if (!context.mounted) return;
  await Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => SubtitleEditorScreen(trackId: detail.track.id!),
    ),
  );
}
