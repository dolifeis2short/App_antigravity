/// Application-wide constants for the Google Antigravity Web App wrapper.
class AppConfig {
  const AppConfig._();

  static const String appTitle = 'Antigravity';
  static const String webAppUrl = 'https://antigravity.google.com';
  static const String docsUrl = 'https://antigravity.google/docs/getting-started';
  static const String defaultHost = 'antigravity.google.com';

  static Uri get webAppUri => Uri.parse(webAppUrl);
  static Uri get docsUri => Uri.parse(docsUrl);

  /// Schemes handled inside the embedded WebView.
  static const Set<String> inAppSchemes = {'http', 'https'};

  /// Standard mobile Chrome User-Agent (without `; wv`) for embedded WebView mode.
  static const String mobileChromeUserAgent =
      'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36';

  /// Desktop Chrome User-Agent for Desktop View mode in the embedded WebView.
  static const String desktopChromeUserAgent =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36';
}
