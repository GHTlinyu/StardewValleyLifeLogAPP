import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/user_page.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

void main() {
  testWidgets('显示用户页标题与内容（中文）', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('zh'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const UserPage(),
      ),
    );

    expect(find.byType(UserPage), findsOneWidget);
    expect(find.text('用户'), findsOneWidget);
    expect(find.text('用户信息'), findsOneWidget);
  });
}
