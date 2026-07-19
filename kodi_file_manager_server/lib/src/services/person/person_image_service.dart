import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:path/path.dart' as p;
import 'package:serverpod/serverpod.dart';

class PersonImageService {
  /// Cached under the media mount so images survive container rebuilds/restarts.
  PersonImageService({String? imageDirectory})
      : imageDirectory = imageDirectory ??
            Platform.environment['PERSON_IMAGE_DIR'] ??
            '/media/.kfm_people';

  final String imageDirectory;

  Directory get _dir => Directory(imageDirectory);

  Future<void> ensureDirectory() async {
    if (!await _dir.exists()) {
      await _dir.create(recursive: true);
    }
  }

  Future<Person> ensureDownloaded(Session session, Person person) async {
    final thumb = person.thumb?.trim();
    if (thumb == null || thumb.isEmpty) {
      return person;
    }
    if (!thumb.startsWith('http://') && !thumb.startsWith('https://')) {
      return person;
    }

    final hasFile = person.localImagePath != null &&
        await File(person.localImagePath!).exists();
    if (hasFile && person.thumb == thumb) {
      return person;
    }

    try {
      return await setImageFromUrl(session, person, thumb, force: true);
    } on AppException catch (e) {
      session.log(
        'Skipping person image for ${person.name}: ${e.message}',
        level: LogLevel.warning,
      );
      return person;
    }
  }

  Future<Person> setImageFromUrl(
    Session session,
    Person person,
    String url, {
    bool force = false,
  }) async {
    final thumb = url.trim();
    if (thumb.isEmpty) {
      throw AppException(message: 'Image URL is empty');
    }
    if (!thumb.startsWith('http://') && !thumb.startsWith('https://')) {
      throw AppException(
        message: 'Image URL must start with http:// or https://',
        details: thumb,
      );
    }

    final hasFile = person.localImagePath != null &&
        await File(person.localImagePath!).exists();
    if (!force && hasFile && person.thumb == thumb) {
      return person;
    }

    try {
      await ensureDirectory();
      final response = await http.get(
        Uri.parse(thumb),
        headers: const {
          'User-Agent': 'kodi_file_manager/1.0',
          'Accept': 'image/*,*/*',
        },
      ).timeout(const Duration(seconds: 8));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AppException(
          message: 'Failed to download image',
          details: 'HTTP ${response.statusCode}',
        );
      }
      if (response.bodyBytes.isEmpty) {
        throw AppException(message: 'Downloaded image was empty');
      }

      final contentType =
          response.headers['content-type']?.split(';').first.trim();
      return _persistImage(
        session,
        person,
        bytes: response.bodyBytes,
        contentType: contentType,
        sourceHint: thumb,
        thumbUrl: thumb,
      );
    } on AppException {
      rethrow;
    } catch (e, stack) {
      session.log(
        'Error downloading person image for ${person.name}: $e',
        level: LogLevel.warning,
        stackTrace: stack,
      );
      throw AppException(
        message: 'Error downloading image',
        details: '$e',
      );
    }
  }

  Future<Person> saveUploadedImage(
    Session session,
    Person person, {
    required List<int> bytes,
    String? contentType,
    String? fileName,
  }) async {
    if (bytes.isEmpty) {
      throw AppException(message: 'Uploaded image was empty');
    }

    return _persistImage(
      session,
      person,
      bytes: bytes,
      contentType: contentType,
      sourceHint: fileName ?? 'upload.jpg',
      thumbUrl: person.thumb,
    );
  }

  Future<Person> _persistImage(
    Session session,
    Person person, {
    required List<int> bytes,
    String? contentType,
    required String sourceHint,
    String? thumbUrl,
  }) async {
    await ensureDirectory();
    final ext = _extensionFor(contentType, sourceHint);
    final filePath = p.join(imageDirectory, 'person_${person.id}$ext');
    await File(filePath).writeAsBytes(bytes, flush: true);

    if (person.localImagePath != null &&
        person.localImagePath != filePath &&
        await File(person.localImagePath!).exists()) {
      await File(person.localImagePath!).delete();
    }

    person.localImagePath = filePath;
    person.imageContentType = contentType ?? 'image/jpeg';
    if (thumbUrl != null && thumbUrl.trim().isNotEmpty) {
      person.thumb = thumbUrl.trim();
    }
    person.updatedAt = DateTime.now().toUtc();
    return Person.db.updateRow(session, person);
  }

  Future<ByteData?> readImageBytes(Person person) async {
    final path = person.localImagePath;
    if (path == null) return null;
    final file = File(path);
    if (!await file.exists()) return null;
    final bytes = await file.readAsBytes();
    return ByteData.sublistView(Uint8List.fromList(bytes));
  }

  Future<int> deleteAllImages() async {
    if (!await _dir.exists()) return 0;
    var count = 0;
    await for (final entity in _dir.list()) {
      if (entity is File) {
        await entity.delete();
        count++;
      }
    }
    return count;
  }

  String _extensionFor(String? contentType, String url) {
    switch (contentType) {
      case 'image/png':
        return '.png';
      case 'image/webp':
        return '.webp';
      case 'image/gif':
        return '.gif';
      case 'image/jpeg':
      case 'image/jpg':
        return '.jpg';
    }
    final lower = url.toLowerCase();
    if (lower.contains('.png')) return '.png';
    if (lower.contains('.webp')) return '.webp';
    if (lower.contains('.gif')) return '.gif';
    return '.jpg';
  }
}
