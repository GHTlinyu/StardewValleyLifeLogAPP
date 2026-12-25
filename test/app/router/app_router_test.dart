import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/app/router/app_router.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/home_page.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/providers/life_log_controller.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/user_page.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

import '../../helpers/life_log_controller_fakes.dart';

void main() {
  group('AppRoutePaths', () {
    test('路径常量正确', () {
      expect(AppRoutePaths.home, '/');
      expect(AppRoutePaths.user, '/user');
    });
  });

  group('createAppRouter', () {
    testWidgets('初始进入首页', (WidgetTester tester) async {
      final router = createAppRouter();
      addTearDown(() => router.dispose());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            lifeLogControllerProvider.overrideWith(EmptyLifeLogController.new),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            locale: const Locale('zh'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(HomePage), findsOneWidget);
      expect(find.byType(UserPage), findsNothing);
    });

    testWidgets('跳转到 /user 显示用户页', (WidgetTester tester) async {
      final router = createAppRouter();
      addTearDown(() => router.dispose());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            lifeLogControllerProvider.overrideWith(EmptyLifeLogController.new),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            locale: const Locale('zh'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();

      router.go(AppRoutePaths.user);
      await tester.pumpAndSettle();

      expect(find.byType(UserPage), findsOneWidget);
    });
  });
}
