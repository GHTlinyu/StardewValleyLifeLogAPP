import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/app/localization/locale_provider.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 语言选择按钮（简体中文 / English）。
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  String _labelFor(AppLocalizations l10n, Locale locale) {
    return switch (locale.languageCode) {
      'zh' => l10n.languageChinese,
      'en' => l10n.languageEnglish,
      _ => locale.toLanguageTag(),
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Locale locale = ref.watch(localeProvider);
    final AppLocalizations l10n = AppLocalizations.of(context);

    return PopupMenuButton<Locale>(
      tooltip: l10n.languageTitle,
      icon: const Icon(Icons.translate),
      initialValue: locale,
      onSelected: (Locale selected) {
        ref.read(localeProvider.notifier).setLocale(selected);
      },
      itemBuilder: (BuildContext context) => AppLocalizations.supportedLocales
          .map(
            (Locale option) => PopupMenuItem<Locale>(
              value: option,
              child: Row(
                children: <Widget>[
                  Icon(
                    option == locale ? Icons.check : Icons.language,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(_labelFor(l10n, option)),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
