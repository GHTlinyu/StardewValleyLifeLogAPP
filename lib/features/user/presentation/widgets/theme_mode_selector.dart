import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/app/theme/theme_mode_provider.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 主题模式选择按钮（跟随系统 / 浅色 / 深色）。
class ThemeModeSelector extends ConsumerWidget {
  const ThemeModeSelector({super.key});

  IconData _iconFor(ThemeMode mode) => switch (mode) {
    ThemeMode.system => Icons.brightness_auto,
    ThemeMode.light => Icons.light_mode,
    ThemeMode.dark => Icons.dark_mode,
  };

  String _labelFor(AppLocalizations l10n, ThemeMode mode) => switch (mode) {
    ThemeMode.system => l10n.themeModeSystem,
    ThemeMode.light => l10n.themeModeLight,
    ThemeMode.dark => l10n.themeModeDark,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeMode themeMode = ref.watch(themeModeProvider);
    final AppLocalizations l10n = AppLocalizations.of(context);

    return PopupMenuButton<ThemeMode>(
      tooltip: l10n.themeModeTitle,
      icon: Icon(_iconFor(themeMode)),
      initialValue: themeMode,
      onSelected: (ThemeMode mode) {
        ref.read(themeModeProvider.notifier).setThemeMode(mode);
      },
      itemBuilder: (BuildContext context) => ThemeMode.values
          .map(
            (ThemeMode mode) => PopupMenuItem<ThemeMode>(
              value: mode,
              child: Row(
                children: [
                  Icon(_iconFor(mode), size: 20),
                  const SizedBox(width: 8),
                  Text(_labelFor(l10n, mode)),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
