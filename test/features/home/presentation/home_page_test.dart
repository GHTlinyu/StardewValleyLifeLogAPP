import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:stardew_valley_life_log_app/app/router/app_router.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_exception.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event_detail.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/providers/life_log_controller.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/user_page.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

import '../../../helpers/life_log_controller_fakes.dart';

Widget _buildApp(
  GoRouter router, {
  required LifeLogController controller,
  Locale locale = const Locale('zh'),
}) {
  return ProviderScope(
    overrides: [lifeLogControllerProvider.overrideWith(() => controller)],
    child: MaterialApp.router(
      routerConfig: router,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
}

void main() {
  testWidgets('无数据库时显示空状态，点击导入按钮触发导入', (WidgetTester tester) async {
    final router = createAppRouter();
    addTearDown(() => router.dispose());
    final controller = StaticLifeLogController(const LifeLogHomeState.empty());

    await tester.pumpWidget(_buildApp(router, controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('首页'), findsOneWidget);
    expect(find.text('尚未导入日志数据库'), findsOneWidget);
    expect(find.text('导入 life_log.db'), findsOneWidget);

    await tester.tap(find.text('导入 life_log.db'));
    await tester.pump();
    expect(controller.pickAndImportCalls, 1);
  });

  testWidgets('空状态英文文案', (WidgetTester tester) async {
    final router = createAppRouter();
    addTearDown(() => router.dispose());
    final controller = StaticLifeLogController(const LifeLogHomeState.empty());

    await tester.pumpWidget(
      _buildApp(router, controller: controller, locale: const Locale('en')),
    );
    await tester.pumpAndSettle();

    expect(find.text('No log database imported'), findsOneWidget);
    expect(find.text('Import life_log.db'), findsOneWidget);
  });

  testWidgets('点击用户按钮跳转到用户页', (WidgetTester tester) async {
    final router = createAppRouter();
    addTearDown(() => router.dispose());
    final controller = StaticLifeLogController(const LifeLogHomeState.empty());

    await tester.pumpWidget(_buildApp(router, controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('用户页'));
    await tester.pumpAndSettle();

    expect(find.byType(UserPage), findsOneWidget);
    expect(find.text('用户信息'), findsOneWidget);
  });

  testWidgets('已有日志时显示事件卡片与详情', (WidgetTester tester) async {
    final router = createAppRouter();
    addTearDown(() => router.dispose());
    final event = LifeLogEvent(
      id: 1,
      eventType: 'npc_dialogue',
      category: 'social',
      saveId: 'save_a',
      gameDay: '1 Spring Year 1',
      gameTime: '06:00',
      occurredAt: DateTime.utc(2026, 1, 1),
      whichFarm: 'Standard',
      locationName: 'Farm',
      tileX: 1,
      tileY: 2,
      detail: const NpcDialogueEventDetail(
        npcName: 'Abigail',
        npcDisplayName: '阿比盖尔',
        dialogueText: '你好！',
      ),
    );
    final controller = StaticLifeLogController(
      LifeLogHomeState(hasFile: true, events: <LifeLogEvent>[event]),
    );

    await tester.pumpWidget(_buildApp(router, controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('NPC 对话'), findsOneWidget);
    expect(find.text('1 Spring Year 1 06:00'), findsOneWidget);
    expect(find.text('阿比盖尔'), findsOneWidget);
    expect(find.text('你好！'), findsOneWidget);
  });

  testWidgets('加载失败时显示错误信息', (WidgetTester tester) async {
    final router = createAppRouter();
    addTearDown(() => router.dispose());
    final controller = ErrorLifeLogController(
      const LifeLogException(LifeLogErrorCode.invalidFile),
    );

    await tester.pumpWidget(_buildApp(router, controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('加载日志数据库失败'), findsOneWidget);
    expect(find.text('所选文件不是有效的 SQLite 数据库。'), findsOneWidget);
  });
}
