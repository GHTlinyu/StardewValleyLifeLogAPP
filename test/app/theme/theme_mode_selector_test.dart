import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/app/theme/theme_mode_provider.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/widgets/theme_mode_selector.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

void main() {
  testWidgets('显示主题菜单并可切换为浅色', (WidgetTester tester) async {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            appBar: AppBar(actions: const <Widget>[ThemeModeSelector()]),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.brightness_auto), findsOneWidget);

    await tester.tap(find.byTooltip('主题'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('浅色'));
    await tester.pumpAndSettle();

    expect(container.read(themeModeProvider), ThemeMode.light);
    expect(find.byIcon(Icons.light_mode), findsOneWidget);
  });
}
