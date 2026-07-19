import 'package:kodi_file_manager_server/src/generated/protocol.dart';
import 'package:kodi_file_manager_server/src/services/admin/admin_service.dart';
import 'package:serverpod/serverpod.dart';

class AdminEndpoint extends Endpoint {
  final _admin = AdminService();

  /// Clears all application media/library data for a clean import test.
  Future<ClearDatabaseResult> clearAllData(Session session) {
    return _admin.clearAllData(session);
  }
}
