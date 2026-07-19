import 'dart:io';

import 'package:serverpod/serverpod.dart';

import 'package:kodi_file_manager_server/src/services/admin/admin_service.dart';
import 'package:kodi_file_manager_server/src/services/library/library_path_service.dart';
import 'package:kodi_file_manager_server/src/web/rest/rest_api_route.dart';
import 'package:kodi_file_manager_server/src/web/routes/health_route.dart';
import 'package:kodi_file_manager_server/src/web/routes/root.dart';

import 'src/generated/protocol.dart';
import 'src/generated/endpoints.dart';

// This is the starting point of your Serverpod server. In most cases, you will
// only need to make additions to this file if you add future calls,  are
// configuring Relic (Serverpod's web-server), or need custom setup work.

void run(List<String> args) async {
  // Initialize Serverpod and connect it with your generated code.
  final pod = Serverpod(
    args,
    Protocol(),
    Endpoints(),
  );

  // If you are using any future calls, they need to be registered here.
  // pod.registerFutureCall(ExampleFutureCall(), 'exampleFutureCall');

  // Liveness/readiness probe (always public, no REST_API_KEY).
  pod.webServer.addRoute(HealthRoute(), '/health');

  // Public REST API for Kodi / HTTP clients (webServer port, default 8082).
  // Separate Route instances required — addRoute mutates matchPath on the route.
  pod.webServer.addRoute(RestApiRoute(), '/api/v1');
  pod.webServer.addRoute(RestApiRoute(), '/api/v1/*');

  // Setup a default page at the web root.
  pod.webServer.addRoute(RouteRoot(), '/');
  pod.webServer.addRoute(RouteRoot(), '/index.html');
  // Serve all files in the /static directory.
  pod.webServer.addRoute(
    RouteStaticDirectory(serverDirectory: 'static', basePath: '/'),
    '/*',
  );

  // Start the server.
  await pod.start();

  final session = await pod.createSession(enableLogging: false);
  try {
    final clearOnStart =
        Platform.environment['DEV_CLEAR_ON_START']?.toLowerCase();
    if (clearOnStart == 'true' || clearOnStart == '1') {
      print('DEV_CLEAR_ON_START enabled — clearing database and cached images');
      final result = await AdminService().clearAllData(session);
      print(result.message);
    } else {
      // Seed /media library root when the Docker Compose mount is present.
      await LibraryPathService().ensureDefaultMediaRoot(session);
    }
  } finally {
    await session.close();
  }
}
