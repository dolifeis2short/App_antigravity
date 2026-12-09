import 'package:material_ui/material_ui.dart';

import 'config/app_config.dart';
import 'screens/antigravity_home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AntigravityApp());
}

/// Root widget for the Google Antigravity mobile web app wrapper.
class AntigravityApp extends StatelessWidget {
  const AntigravityApp({
    super.key,
    this.autoLaunch = true,
    this.urlLauncher,
    this.webViewBuilder,
  });

  final bool autoLaunch;
  final AntigravityUrlLauncher? urlLauncher;
  final WidgetBuilder? webViewBuilder;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.appTitle,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A73E8),
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8AB4F8),
          brightness: Brightness.dark,
        ),
      ),
      home: AntigravityHomeScreen(
        autoLaunch: autoLaunch,
        urlLauncher: urlLauncher,
        webViewBuilder: webViewBuilder,
      ),
    );
  }
}
