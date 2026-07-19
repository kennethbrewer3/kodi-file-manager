import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:http/http.dart' as http;
import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:path/path.dart' as p;

/// Downloads subtitle file content from a remote URL (.srt or .zip containing .srt).
class SrtDownloadService {
  Future<String> downloadSrtText(String url) async {
    final trimmed = url.trim();
    if (trimmed.isEmpty) {
      throw AppException(message: 'Subtitle URL is empty');
    }
    if (!trimmed.startsWith('http://') && !trimmed.startsWith('https://')) {
      throw AppException(
        message: 'Subtitle URL must start with http:// or https://',
        details: trimmed,
      );
    }

    late http.Response response;
    try {
      response = await http.get(
        Uri.parse(trimmed),
        headers: const {
          'User-Agent':
              'Mozilla/5.0 (compatible; kodi_file_manager/1.0; +https://localhost)',
          'Accept':
              'text/plain,application/x-subrip,application/zip,application/octet-stream,*/*',
        },
      ).timeout(const Duration(seconds: 30));
    } catch (e) {
      throw AppException(
        message: 'Failed to download subtitle URL',
        details: '$e',
      );
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AppException(
        message: 'Failed to download subtitle URL',
        details: 'HTTP ${response.statusCode}',
      );
    }
    if (response.bodyBytes.isEmpty) {
      throw AppException(message: 'Downloaded subtitle was empty');
    }

    final contentType =
        response.headers['content-type']?.split(';').first.trim().toLowerCase();
    final bytes = response.bodyBytes;
    final pathHint = Uri.parse(trimmed).path.toLowerCase();

    if (_looksLikeHtml(bytes, contentType)) {
      throw AppException(
        message: 'URL returned a web page, not a subtitle file',
        details:
            'Use a direct link to an .srt or .zip file (OpenSubtitles download '
            'link), not the subtitle details page.',
      );
    }

    if (_isZip(bytes, contentType, pathHint)) {
      return _srtFromZip(bytes);
    }
    if (_isGzip(bytes, contentType, pathHint)) {
      final decoded = GZipDecoder().decodeBytes(bytes);
      return _decodeText(Uint8List.fromList(decoded));
    }

    final text = _decodeText(bytes);
    if (!_looksLikeSrt(text)) {
      throw AppException(
        message: 'Downloaded content does not look like an SRT subtitle',
        details:
            'Expected an .srt file or a .zip containing one. '
            'First bytes: ${text.substring(0, text.length.clamp(0, 80))}',
      );
    }
    return text;
  }

  bool _looksLikeHtml(List<int> bytes, String? contentType) {
    if (contentType != null && contentType.contains('text/html')) return true;
    final head = _decodeText(bytes.length > 200 ? bytes.sublist(0, 200) : bytes)
        .trimLeft()
        .toLowerCase();
    return head.startsWith('<!doctype html') || head.startsWith('<html');
  }

  bool _isZip(List<int> bytes, String? contentType, String pathHint) {
    if (pathHint.endsWith('.zip')) return true;
    if (contentType != null && contentType.contains('zip')) {
      return true;
    }
    return bytes.length >= 4 &&
        bytes[0] == 0x50 &&
        bytes[1] == 0x4b &&
        (bytes[2] == 0x03 || bytes[2] == 0x05 || bytes[2] == 0x07) &&
        (bytes[3] == 0x04 || bytes[3] == 0x06 || bytes[3] == 0x08);
  }

  bool _isGzip(List<int> bytes, String? contentType, String pathHint) {
    if (pathHint.endsWith('.gz')) return true;
    if (contentType != null && contentType.contains('gzip')) return true;
    return bytes.length >= 2 && bytes[0] == 0x1f && bytes[1] == 0x8b;
  }

  String _srtFromZip(List<int> bytes) {
    final archive = ZipDecoder().decodeBytes(bytes);
    final srtFiles = archive.files.where((f) {
      if (!f.isFile) return false;
      final name = f.name.toLowerCase();
      return name.endsWith('.srt') && !name.contains('__macosx');
    }).toList();
    if (srtFiles.isEmpty) {
      throw AppException(
        message: 'ZIP did not contain an .srt file',
        details: archive.files.map((f) => p.basename(f.name)).join(', '),
      );
    }
    srtFiles.sort((a, b) => a.name.length.compareTo(b.name.length));
    final file = srtFiles.first;
    final content = file.content;
    if (content is! List<int>) {
      throw AppException(message: 'Could not read .srt from ZIP');
    }
    return _decodeText(Uint8List.fromList(content));
  }

  String _decodeText(List<int> bytes) {
    // Strip UTF-8 BOM if present.
    var data = bytes;
    if (data.length >= 3 &&
        data[0] == 0xef &&
        data[1] == 0xbb &&
        data[2] == 0xbf) {
      data = data.sublist(3);
    }
    try {
      return utf8.decode(data, allowMalformed: false);
    } catch (_) {
      return latin1.decode(data);
    }
  }

  bool _looksLikeSrt(String text) {
    final sample = text.replaceAll('\r\n', '\n').trimLeft();
    if (sample.isEmpty) return false;
    return RegExp(
      r'(\d{1,2}:\d{2}:\d{2}[,.]\d{1,3}\s*-->\s*\d{1,2}:\d{2}:\d{2}[,.]\d{1,3})',
    ).hasMatch(sample);
  }
}
