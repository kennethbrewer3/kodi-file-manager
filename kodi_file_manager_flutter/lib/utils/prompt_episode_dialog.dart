import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EpisodeCreateValues {
  const EpisodeCreateValues({
    required this.title,
    required this.season,
    required this.episodeNumber,
  });

  final String title;
  final int season;
  final int episodeNumber;
}

/// Prompt for season, episode number, and title. Returns null if cancelled.
Future<EpisodeCreateValues?> promptEpisodeDialog(
  BuildContext context, {
  int initialSeason = 1,
  int initialEpisode = 1,
}) async {
  final titleController = TextEditingController();
  final seasonController =
      TextEditingController(text: '$initialSeason');
  final episodeController =
      TextEditingController(text: '$initialEpisode');

  final result = await showDialog<EpisodeCreateValues>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('New episode'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: seasonController,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'Season',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: episodeController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'Episode',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'Optional',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) {
                final values = _parseEpisodeValues(
                  titleController.text,
                  seasonController.text,
                  episodeController.text,
                  initialSeason: initialSeason,
                  initialEpisode: initialEpisode,
                );
                if (values != null) {
                  Navigator.of(context).pop(values);
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final values = _parseEpisodeValues(
                titleController.text,
                seasonController.text,
                episodeController.text,
                initialSeason: initialSeason,
                initialEpisode: initialEpisode,
              );
              if (values != null) {
                Navigator.of(context).pop(values);
              }
            },
            child: const Text('Create'),
          ),
        ],
      );
    },
  );

  titleController.dispose();
  seasonController.dispose();
  episodeController.dispose();
  return result;
}

EpisodeCreateValues? _parseEpisodeValues(
  String title,
  String seasonText,
  String episodeText, {
  required int initialSeason,
  required int initialEpisode,
}) {
  final season = int.tryParse(seasonText.trim()) ?? initialSeason;
  final episode = int.tryParse(episodeText.trim()) ?? initialEpisode;
  if (season < 0 || episode < 0) return null;
  return EpisodeCreateValues(
    title: title.trim(),
    season: season,
    episodeNumber: episode,
  );
}
