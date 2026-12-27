import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/widgets/language_selector.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/widgets/theme_mode_selector.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 用户页：提供语言与主题切换（后续功能待补充）。
class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.userTitle)),
      body: ListView(
        children: <Widget>[
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.languageTitle),
            trailing: const LanguageSelector(),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.brightness_6_outlined),
            title: Text(l10n.themeModeTitle),
            trailing: const ThemeModeSelector(),
          ),
        ],
      ),
    );
  }
}
