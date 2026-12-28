import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/widgets/language_selector.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/widgets/theme_mode_selector.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';
import 'package:stardew_valley_life_log_app/shared/widgets/app_logo.dart';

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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: <Widget>[
                AppLogo(
                  size: 56,
                  borderRadius: 14,
                  semanticLabel: l10n.appTitle,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.appTitle,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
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
