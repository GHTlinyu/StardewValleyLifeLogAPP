import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 用户页。
class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.userTitle)),
      body: Center(child: Text(l10n.userInfo)),
    );
  }
}
