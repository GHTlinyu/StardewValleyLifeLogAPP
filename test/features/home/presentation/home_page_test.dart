import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:stardew_valley_life_log_app/app/router/app_router.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/home_page.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/user_page.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

Widget _buildApp(GoRouter router, {Locale locale = const Locale('zh')}) {
  return ProviderScope(
    child: MaterialApp.router(
      routerConfig: router,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
}

void main() {
  testWidgets('显示首页标题、文案与入口按钮（中文）', (WidgetTester tester) async {
    final router = createAppRouter();
    addTearDown(() => router.dispose());

    await tester.pumpWidget(_buildApp(router));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('首页'), findsOneWidget);
    expect(find.text('星露谷生活日志'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, '进入用户页'), findsOneWidget);
  });

  testWidgets('显示首页文案（英文）', (WidgetTester tester) async {
    final router = createAppRouter();
    addTearDown(() => router.dispose());

    await tester.pumpWidget(_buildApp(router, locale: const Locale('en')));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Stardew Valley Life Log'), findsOneWidget);
    expect(
      find.widgetWithText(ElevatedButton, 'Go to User Page'),
      findsOneWidget,
    );
  });

  testWidgets('点击“进入用户页”跳转到用户页', (WidgetTester tester) async {
    final router = createAppRouter();
    addTearDown(() => router.dispose());

    await tester.pumpWidget(_buildApp(router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('进入用户页'));
    await tester.pumpAndSettle();

    expect(find.byType(UserPage), findsOneWidget);
    expect(find.text('用户信息'), findsOneWidget);
  });
}
