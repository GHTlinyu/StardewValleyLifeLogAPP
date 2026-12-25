import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

void main() {
  test('支持中文与英文', () {
    final List<String> languageCodes = AppLocalizations.supportedLocales
        .map((Locale locale) => locale.languageCode)
        .toList();

    expect(languageCodes, containsAll(<String>['zh', 'en']));
  });

  test('加载中文文案', () async {
    final AppLocalizations l10n = await AppLocalizations.delegate.load(
      const Locale('zh'),
    );

    expect(l10n.appTitle, '星露谷生活日志');
    expect(l10n.homeTitle, '首页');
    expect(l10n.homeWelcome, '星露谷生活日志');
    expect(l10n.homeGoToUser, '用户页');
    expect(l10n.userTitle, '用户');
    expect(l10n.userInfo, '用户信息');
    expect(l10n.themeModeTitle, '主题');
    expect(l10n.themeModeSystem, '跟随系统');
    expect(l10n.themeModeLight, '浅色');
    expect(l10n.themeModeDark, '深色');
    expect(l10n.homeEmptyNoFileTitle, '尚未导入日志数据库');
    expect(l10n.homeImportButton, '导入 life_log.db');
    expect(l10n.eventTypeNpcDialogue, 'NPC 对话');
    expect(l10n.lifeLogErrorInvalidFile, '所选文件不是有效的 SQLite 数据库。');
    expect(l10n.changeReasonTalk, '每日对话');
  });

  test('加载英文文案', () async {
    final AppLocalizations l10n = await AppLocalizations.delegate.load(
      const Locale('en'),
    );

    expect(l10n.appTitle, 'Stardew Valley Life Log');
    expect(l10n.homeTitle, 'Home');
    expect(l10n.homeWelcome, 'Stardew Valley Life Log');
    expect(l10n.homeGoToUser, 'User Page');
    expect(l10n.userTitle, 'User');
    expect(l10n.userInfo, 'User Info');
    expect(l10n.themeModeTitle, 'Theme');
    expect(l10n.themeModeSystem, 'System');
    expect(l10n.themeModeLight, 'Light');
    expect(l10n.themeModeDark, 'Dark');
    expect(l10n.homeEmptyNoFileTitle, 'No log database imported');
    expect(l10n.homeImportButton, 'Import life_log.db');
    expect(l10n.eventTypeNpcDialogue, 'NPC Dialogue');
    expect(
      l10n.lifeLogErrorInvalidFile,
      'The selected file is not a valid SQLite database.',
    );
    expect(l10n.changeReasonTalk, 'Daily talk');
  });
}
