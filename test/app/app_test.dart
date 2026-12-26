import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/app/app.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/home_page.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/providers/life_log_controller_provider.dart';

import 'life_log_controller_fakes.dart';

void main() {
  testWidgets('App 初始显示首页并可切换主题模式', (WidgetTester tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('zh');
    tester.platformDispatcher.localesTestValue = const <Locale>[Locale('zh')];
    addTearDown(() {
      tester.platformDispatcher.clearLocaleTestValue();
      tester.platformDispatcher.clearLocalesTestValue();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          lifeLogControllerProvider.overrideWith(EmptyLifeLogController.new),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('首页'), findsOneWidget);
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.system,
    );

    await tester.tap(find.text('老乡'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('主题'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('深色'));
    await tester.pumpAndSettle();

    final MaterialApp app = tester.widget<MaterialApp>(
      find.byType(MaterialApp),
    );
    expect(app.themeMode, ThemeMode.dark);
    expect(app.darkTheme?.brightness, Brightness.dark);
  });
}
