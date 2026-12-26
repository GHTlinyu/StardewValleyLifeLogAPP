import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/app/localization/locale_provider.dart';
import 'package:stardew_valley_life_log_app/app/router/app_router.dart';
import 'package:stardew_valley_life_log_app/app/theme/app_theme.dart';
import 'package:stardew_valley_life_log_app/app/theme/theme_mode_provider.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 应用根 Widget。
class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeMode themeMode = ref.watch(themeModeProvider);
    final Locale locale = ref.watch(localeProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      routerConfig: appRouter,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
