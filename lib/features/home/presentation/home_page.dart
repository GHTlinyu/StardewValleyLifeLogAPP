import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stardew_valley_life_log_app/app/theme/theme_mode_selector.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 首页。
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: const <Widget>[ThemeModeSelector()],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.homeWelcome),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.push('/user'),
              child: Text(l10n.homeGoToUser),
            ),
          ],
        ),
      ),
    );
  }
}
