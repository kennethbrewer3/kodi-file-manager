/// Formats milliseconds as SRT timestamp `HH:MM:SS,mmm`.
String formatSrtTimestamp(int totalMs) {
  final ms = totalMs.clamp(0, 359999999);
  final millis = ms % 1000;
  final totalSeconds = ms ~/ 1000;
  final s = totalSeconds % 60;
  final totalMinutes = totalSeconds ~/ 60;
  final m = totalMinutes % 60;
  final h = totalMinutes ~/ 60;
  return '${h.toString().padLeft(2, '0')}:'
      '${m.toString().padLeft(2, '0')}:'
      '${s.toString().padLeft(2, '0')},'
      '${millis.toString().padLeft(3, '0')}';
}

/// Parses SRT timestamp `HH:MM:SS,mmm` or `HH:MM:SS.mmm`.
int? parseSrtTimestamp(String raw) {
  final match = RegExp(
    r'^(\d{1,2}):(\d{2}):(\d{2})[,.](\d{1,3})$',
  ).firstMatch(raw.trim());
  if (match == null) return null;
  final h = int.parse(match.group(1)!);
  final m = int.parse(match.group(2)!);
  final s = int.parse(match.group(3)!);
  final ms = int.parse(match.group(4)!.padRight(3, '0'));
  if (m > 59 || s > 59) return null;
  return (((h * 60 + m) * 60 + s) * 1000) + ms;
}

/// Builds SRT file content from cue fields.
String buildSrtContent(
  List<({int startMs, int endMs, String text})> cues,
) {
  final buffer = StringBuffer();
  for (var i = 0; i < cues.length; i++) {
    final cue = cues[i];
    buffer.writeln(i + 1);
    buffer.writeln(
      '${formatSrtTimestamp(cue.startMs)} --> ${formatSrtTimestamp(cue.endMs)}',
    );
    buffer.writeln(cue.text);
    if (i < cues.length - 1) {
      buffer.writeln();
    }
  }
  return buffer.toString();
}
