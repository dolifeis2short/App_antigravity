import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_config.dart';
import 'antigravity_webview_screen.dart';

typedef AntigravityUrlLauncher = Future<bool> Function(
  Uri uri,
  LaunchMode mode,
);

/// Primary launcher screen for Google Antigravity Web App.
///
/// On app startup it automatically launches https://antigravity.google.com
/// inside Chrome Custom Tabs (or SFSafariViewController on iOS) so Google
/// sign-in, passkeys, and pull-to-refresh work natively. Users can also
/// re-open the web app or switch to the embedded WebView (desktop/mobile) mode.
class AntigravityHomeScreen extends StatefulWidget {
  const AntigravityHomeScreen({
    super.key,
    this.autoLaunch = true,
    this.urlLauncher,
    this.webViewBuilder,
  });

  final bool autoLaunch;
  final AntigravityUrlLauncher? urlLauncher;
  final WidgetBuilder? webViewBuilder;

  @override
  State<AntigravityHomeScreen> createState() => _AntigravityHomeScreenState();
}

class _AntigravityHomeScreenState extends State<AntigravityHomeScreen> {
  bool _isLaunching = false;

  @override
  void initState() {
    super.initState();
    if (widget.autoLaunch) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _openInCustomTabs(AppConfig.webAppUri);
      });
    }
  }

  Future<bool> _invokeLauncher(Uri uri, LaunchMode mode) {
    final customLauncher = widget.urlLauncher;
    if (customLauncher != null) {
      return customLauncher(uri, mode);
    }
    return launchUrl(
      uri,
      mode: mode,
      browserConfiguration: const BrowserConfiguration(showTitle: true),
    );
  }

  Future<void> _openInCustomTabs(Uri uri) async {
    if (_isLaunching) return;
    setState(() => _isLaunching = true);

    try {
      var launched = await _invokeLauncher(uri, LaunchMode.inAppBrowserView);
      if (!launched) {
        launched = await _invokeLauncher(uri, LaunchMode.externalApplication);
      }
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Chrome Custom Tabs를 열 수 없습니다. 내장 WebView 모드를 사용해 주세요.',
            ),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('브라우저 실행 중 오류가 발생했습니다. 내장 WebView 모드를 사용해 주세요.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLaunching = false);
      }
    }
  }

  Future<void> _openExternalBrowser(Uri uri) async {
    try {
      final launched = await _invokeLauncher(
        uri,
        LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('외부 브라우저를 열 수 없습니다.')),
        );
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('외부 브라우저 실행 중 오류가 발생했습니다.')),
      );
    }
  }

  void _openEmbeddedWebView({required bool desktopMode}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AntigravityWebViewScreen(
          initialDesktopMode: desktopMode,
          webViewBuilder: widget.webViewBuilder,
          urlLauncher: widget.urlLauncher,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        size: 38,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    AppConfig.appTitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.lock_outline_rounded,
                        size: 14,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        AppConfig.defaultHost,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  FilledButton.icon(
                    onPressed: _isLaunching
                        ? null
                        : () => _openInCustomTabs(AppConfig.webAppUri),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    icon: _isLaunching
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.rocket_launch_rounded),
                    label: const Text('Antigravity 웹앱 열기'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => _openEmbeddedWebView(desktopMode: true),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    icon: const Icon(Icons.desktop_windows_rounded),
                    label: const Text('내장 WebView (데스크톱 모드)'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => _openEmbeddedWebView(desktopMode: false),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    icon: const Icon(Icons.web_asset_rounded),
                    label: const Text('내장 WebView (모바일 모드)'),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton.icon(
                          onPressed: () =>
                              _openExternalBrowser(AppConfig.webAppUri),
                          icon: const Icon(
                            Icons.open_in_browser_rounded,
                            size: 18,
                          ),
                          label: const Text('외부 브라우저'),
                        ),
                      ),
                      Expanded(
                        child: TextButton.icon(
                          onPressed: () => _openInCustomTabs(AppConfig.docsUri),
                          icon: const Icon(Icons.menu_book_rounded, size: 18),
                          label: const Text('공식 문서'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colorScheme.outlineVariant.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 18,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'PC 화면(New Conversation·프로젝트 선택 바)으로 보려면 Chrome Custom Tabs 우측 상단 ⋮ → "데스크톱 사이트"를 체크하거나, 내장 WebView 데스크톱 모드를 이용해 보세요.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
