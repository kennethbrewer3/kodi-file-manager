import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/library/library_path_service.dart';
import 'package:serverpod/serverpod.dart';

class LibraryEndpoint extends Endpoint {
  final _library = LibraryPathService();

  Future<List<LibraryRoot>> listRoots(Session session) {
    return _library.listRoots(session);
  }

  Future<LibraryRoot> addRoot(
    Session session,
    String name,
    String path,
    String? label,
  ) {
    return _library.addRoot(
      session,
      name: name,
      path: path,
      label: label,
    );
  }

  Future<List<FileEntry>> listDirectory(Session session, String directoryPath) {
    return _library.listDirectory(session, directoryPath);
  }

  Future<String> readTextFile(Session session, String filePath) {
    return _library.readTextFile(session, filePath);
  }

  Future<bool> writeTextFile(
    Session session,
    String filePath,
    String content,
  ) async {
    await _library.writeTextFile(session, filePath, content);
    return true;
  }
}
