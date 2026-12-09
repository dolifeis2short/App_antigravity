import 'package:material_ui/material_ui.dart';

/// Fallback view displayed when the embedded WebView fails to load a page.
class WebErrorView extends StatelessWidget {
  const WebErrorView({
    super.key,
    required this.errorMessage,
    required this.onRetry,
    required this.onOpenCustomTab,
  });

  final String errorMessage;
  final VoidCallback onRetry;
  final VoidCallback onOpenCustomTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ColoredBox(
      color: colorScheme.surface,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off_rounded,
                size: 56,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                '페이지를 불러올 수 없습니다',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                errorMessage,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('다시 시도'),
                  ),
                  OutlinedButton.icon(
                    onPressed: onOpenCustomTab,
                    icon: const Icon(Icons.open_in_browser_rounded),
                    label: const Text('Chrome Custom Tabs로 열기'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
