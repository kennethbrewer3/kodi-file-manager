import 'dart:io';

import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:path/path.dart' as p;
import 'package:serverpod/serverpod.dart';

class LibraryPathService {
  /// Path where docker-compose mounts the host `./media` directory.
  static const dockerMediaMount = '/media';

  Future<List<LibraryRoot>> listRoots(Session session) async {
    await ensureDefaultMediaRoot(session);
    return LibraryRoot.db.find(
      session,
      where: (t) => t.enabled.equals(true),
      orderBy: (t) => t.name,
    );
  }

  /// Ensures a default `/media` library root exists when that mount is present.
  Future<LibraryRoot?> ensureDefaultMediaRoot(Session session) async {
    final mediaDir = Directory(dockerMediaMount);
    if (!await mediaDir.exists()) return null;

    final existing = await LibraryRoot.db.findFirstRow(
      session,
      where: (t) => t.path.equals(dockerMediaMount),
    );
    if (existing != null) return existing;

    return LibraryRoot.db.insertRow(
      session,
      LibraryRoot(
        name: 'Media',
        path: dockerMediaMount,
        label: 'Docker compose ./media mount',
        enabled: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<LibraryRoot> addRoot(
    Session session, {
    required String name,
    required String path,
    String? label,
  }) async {
    final resolved = await resolveLibraryPath(path);
    final dir = Directory(resolved);
    if (!await dir.exists()) {
      final dockerHint = await Directory(dockerMediaMount).exists()
          ? ' When using Docker Compose, use $dockerMediaMount '
              '(host ./media is mounted there).'
          : '';
      throw AppException(
        message: 'Library root path does not exist on the server.$dockerHint',
        details: 'Requested: ${p.normalize(path)}; resolved: $resolved',
      );
    }

    final existing = await LibraryRoot.db.findFirstRow(
      session,
      where: (t) => t.path.equals(resolved),
    );
    if (existing != null) {
      throw AppException(
        message: 'Library root already exists',
        details: resolved,
      );
    }

    return LibraryRoot.db.insertRow(
      session,
      LibraryRoot(
        name: name,
        path: resolved,
        label: label,
        enabled: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Maps host paths like `/Users/.../media` to the container mount `/media`
  /// when that mount exists.
  Future<String> resolveLibraryPath(String path) async {
    final normalized = p.normalize(path.trim());
    if (await Directory(normalized).exists()) {
      return normalized;
    }

    final mediaMount = Directory(dockerMediaMount);
    if (!await mediaMount.exists()) {
      return normalized;
    }

    if (normalized == 'media' ||
        normalized == dockerMediaMount ||
        normalized.endsWith('${p.separator}media')) {
      return dockerMediaMount;
    }

    final marker = '${p.separator}media${p.separator}';
    final idx = normalized.lastIndexOf(marker);
    if (idx >= 0) {
      final relative = normalized.substring(idx + marker.length);
      final mapped = p.normalize(p.join(dockerMediaMount, relative));
      if (await Directory(mapped).exists() || await File(mapped).exists()) {
        return mapped;
      }
    }

    return normalized;
  }

  Future<void> ensureAllowedPath(Session session, String filePath) async {
    final normalized = p.normalize(filePath);
    final roots = await listRoots(session);
    if (roots.isEmpty) {
      throw AppException(
        message:
            'No library roots configured. Add a library root before accessing files.',
      );
    }

    final allowed = roots.any((root) {
      final rootPath = p.normalize(root.path);
      return normalized == rootPath || p.isWithin(rootPath, normalized);
    });

    if (!allowed) {
      throw AppException(
        message: 'Path is outside configured library roots',
        details: normalized,
      );
    }
  }

  Future<List<FileEntry>> listDirectory(
    Session session,
    String directoryPath,
  ) async {
    final normalized = p.normalize(directoryPath);
    await ensureAllowedPath(session, normalized);

    final dir = Directory(normalized);
    if (!await dir.exists()) {
      throw AppException(
        message: 'Directory does not exist',
        details: normalized,
      );
    }

    final entries = <FileEntry>[];
    await for (final entity in dir.list(followLinks: false)) {
      final stat = await entity.stat();
      final isDir = entity is Directory;
      entries.add(
        FileEntry(
          name: p.basename(entity.path),
          path: entity.path,
          isDirectory: isDir,
          sizeBytes: isDir ? null : stat.size,
          modifiedAt: stat.modified.toUtc(),
        ),
      );
    }

    entries.sort((a, b) {
      if (a.isDirectory != b.isDirectory) {
        return a.isDirectory ? -1 : 1;
      }
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return entries;
  }

  Future<String> readTextFile(Session session, String filePath) async {
    final normalized = p.normalize(filePath);
    await ensureAllowedPath(session, normalized);
    final file = File(normalized);
    if (!await file.exists()) {
      throw AppException(message: 'File does not exist', details: normalized);
    }
    return file.readAsString();
  }

  Future<void> writeTextFile(
    Session session,
    String filePath,
    String content,
  ) async {
    final normalized = p.normalize(filePath);
    await ensureAllowedPath(session, normalized);
    final file = File(normalized);
    await file.parent.create(recursive: true);
    await file.writeAsString(content);
  }
}
