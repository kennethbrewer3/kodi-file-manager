import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'screens/home_screen.dart';
import 'theme_controller.dart';

const _apiUrlFromEnv = String.fromEnvironment('API_URL');

/// Singleton client for talking to the Serverpod backend.
///
/// Override at build time with `--dart-define=API_URL=http://host:8080/`.
/// Batch NFO import can take several minutes while artwork/cast images download.
var client = Client(
  _resolveApiUrl(),
  connectionTimeout: const Duration(minutes: 10),
)..connectivityMonitor = FlutterConnectivityMonitor();

String _resolveApiUrl() {
  if (_apiUrlFromEnv.isNotEmpty) {
    return _apiUrlFromEnv.endsWith('/') ? _apiUrlFromEnv : '$_apiUrlFromEnv/';
  }
  return 'http://$localhost:8080/';
}

const _seedColor = Color(0xFF1B4D3E);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeController = ThemeController();
  await themeController.load();
  runApp(KodiFileManagerApp(themeController: themeController));
}

class KodiFileManagerApp extends StatelessWidget {
  const KodiFileManagerApp({super.key, required this.themeController});

  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      controller: themeController,
      child: ListenableBuilder(
        listenable: themeController,
        builder: (context, _) {
          return MaterialApp(
            title: 'Kodi File Manager',
            themeMode: themeController.mode,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: _seedColor,
                brightness: Brightness.light,
              ),
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: _seedColor,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
