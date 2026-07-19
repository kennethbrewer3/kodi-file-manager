import 'package:kodi_file_manager_server/src/generated/protocol.dart';

class ParsedSrtCue {
  ParsedSrtCue({
    required this.index,
    required this.startMs,
    required this.endMs,
    required this.text,
  });

  final int index;
  final int startMs;
  final int endMs;
  final String text;
}

class SrtService {
  List<ParsedSrtCue> parse(String content) {
    final normalized = content.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    final blocks = normalized.split(RegExp(r'\n\s*\n'));
    final cues = <ParsedSrtCue>[];

    for (final block in blocks) {
      final lines = block
          .split('\n')
          .map((l) => l.trimRight())
          .where((l) => l.trim().isNotEmpty)
          .toList();
      if (lines.length < 2) continue;

      var lineOffset = 0;
      var index = cues.length + 1;
      if (RegExp(r'^\d+$').hasMatch(lines.first.trim())) {
        index = int.parse(lines.first.trim());
        lineOffset = 1;
      }
      if (lines.length <= lineOffset) continue;

      final timing = lines[lineOffset];
      final match = RegExp(
        r'(\d{2}):(\d{2}):(\d{2})[,.](\d{3})\s*-->\s*(\d{2}):(\d{2}):(\d{2})[,.](\d{3})',
      ).firstMatch(timing);
      if (match == null) continue;

      final startMs = _toMs(
        int.parse(match.group(1)!),
        int.parse(match.group(2)!),
        int.parse(match.group(3)!),
        int.parse(match.group(4)!),
      );
      final endMs = _toMs(
        int.parse(match.group(5)!),
        int.parse(match.group(6)!),
        int.parse(match.group(7)!),
        int.parse(match.group(8)!),
      );
      final text = lines.skip(lineOffset + 1).join('\n');
      cues.add(
        ParsedSrtCue(
          index: index,
          startMs: startMs,
          endMs: endMs,
          text: text,
        ),
      );
    }

    return cues;
  }

  String write(List<SubtitleCue> cues) {
    final sorted = [...cues]..sort((a, b) => a.index.compareTo(b.index));
    final buffer = StringBuffer();
    for (var i = 0; i < sorted.length; i++) {
      final cue = sorted[i];
      buffer.writeln(cue.index);
      buffer.writeln('${_formatTs(cue.startMs)} --> ${_formatTs(cue.endMs)}');
      buffer.writeln(cue.text);
      if (i < sorted.length - 1) {
        buffer.writeln();
      }
    }
    return buffer.toString();
  }

  String writeParsed(List<ParsedSrtCue> cues) {
    final sorted = [...cues]..sort((a, b) => a.index.compareTo(b.index));
    final buffer = StringBuffer();
    for (var i = 0; i < sorted.length; i++) {
      final cue = sorted[i];
      buffer.writeln(cue.index);
      buffer.writeln('${_formatTs(cue.startMs)} --> ${_formatTs(cue.endMs)}');
      buffer.writeln(cue.text);
      if (i < sorted.length - 1) {
        buffer.writeln();
      }
    }
    return buffer.toString();
  }

  int _toMs(int h, int m, int s, int ms) {
    return (((h * 60 + m) * 60 + s) * 1000) + ms;
  }

  String _formatTs(int totalMs) {
    final ms = totalMs % 1000;
    final totalSeconds = totalMs ~/ 1000;
    final s = totalSeconds % 60;
    final totalMinutes = totalSeconds ~/ 60;
    final m = totalMinutes % 60;
    final h = totalMinutes ~/ 60;
    return '${_pad(h, 2)}:${_pad(m, 2)}:${_pad(s, 2)},${_pad(ms, 3)}';
  }

  String _pad(int value, int width) => value.toString().padLeft(width, '0');
}
