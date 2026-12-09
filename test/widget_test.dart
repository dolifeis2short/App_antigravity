import 'dart:async';

import 'package:app_antigravity/config/app_config.dart';
import 'package:app_antigravity/main.dart';
import 'package:app_antigravity/widgets/browser_bottom_bar.dart';
import 'package:app_antigravity/widgets/pull_to_refresh_container.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  test('AppConfig points to https://antigravity.google.com', () {
    expect(AppConfig.webAppUrl, 'https://antigravity.google.com');
    expect(AppConfig.webAppUri.scheme, 'https');
    expect(AppConfig.webAppUri.host, 'antigravity.google.com');
  });

  testWidgets('AntigravityApp auto-launches web app in Chrome Custom Tabs', (
    WidgetTester tester,
  ) async {
    final launched = <(Uri, LaunchMode)>[];

    await tester.pumpWidget(
      AntigravityApp(
        autoLaunch: true,
        urlLauncher: (Uri uri, LaunchMode mode) async {
          launched.add((uri, mode));
          return true;
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(launched, hasLength(1));
    expect(launched.first.$1, AppConfig.webAppUri);
    expect(launched.first.$2, LaunchMode.inAppBrowserView);
    expect(find.text('Antigravity'), findsOneWidget);
    expect(find.text('Antigravity 웹앱 열기'), findsOneWidget);
    expect(find.text('내장 WebView 모드로 열기'), findsOneWidget);
  });

  testWidgets('Embedded WebView mode opens with pull-to-refresh and toolbar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      AntigravityApp(
        autoLaunch: false,
        webViewBuilder: (_) => const Center(child: Text('Mock WebView')),
        urlLauncher: (_, _) async => true,
      ),
    );

    await tester.tap(find.text('내장 WebView 모드로 열기'));
    await tester.pumpAndSettle();

    expect(find.text('Mock WebView'), findsOneWidget);
    expect(find.byType(PullToRefreshContainer), findsOneWidget);
    expect(find.byType(BrowserBottomBar), findsOneWidget);
    expect(find.byTooltip('Chrome Custom Tabs로 열기'), findsAtLeastNWidgets(1));
  });

  testWidgets('PullToRefreshContainer triggers refresh when pulled from top', (
    WidgetTester tester,
  ) async {
    var refreshCount = 0;
    final completer = Completer<void>();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PullToRefreshContainer(
            canPullToRefresh: () => true,
            onRefresh: () {
              refreshCount++;
              return completer.future;
            },
            child: const SizedBox.expand(child: Center(child: Text('WebView'))),
          ),
        ),
      ),
    );

    final gesture = await tester.startGesture(const Offset(200, 120));
    await gesture.moveBy(const Offset(0, 180));
    await tester.pump();
    expect(find.byType(RefreshProgressIndicator), findsOneWidget);

    await gesture.up();
    await tester.pump();
    expect(refreshCount, 1);

    completer.complete();
    await tester.pumpAndSettle();
    expect(find.byType(RefreshProgressIndicator), findsNothing);
  });
}
