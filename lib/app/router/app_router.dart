import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:stardew_valley_life_log_app/app/router/app_shell.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/presentation/daily_memory_page.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/home_page.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/presentation/season_memory_page.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/user_page.dart';

/// 应用路由路径常量。
abstract final class AppRoutePaths {
  static const String home = '/';
  static const String user = '/user';
  static const String dailyMemory = '/memory/:saveId';
  static const String seasonMemory = '/season/:saveId';
}

/// 创建应用路由实例。
GoRouter createAppRouter() => GoRouter(
  initialLocation: AppRoutePaths.home,
  routes: <RouteBase>[
    StatefulShellRoute.indexedStack(
      builder: (
        BuildContext context,
        GoRouterState state,
        StatefulNavigationShell navigationShell,
      ) => AppShell(navigationShell: navigationShell),
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: AppRoutePaths.home,
              name: 'home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: AppRoutePaths.user,
              name: 'user',
              builder: (context, state) => const UserPage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: AppRoutePaths.dailyMemory,
      name: 'dailyMemory',
      builder: (BuildContext context, GoRouterState state) =>
          DailyMemoryPage(saveId: state.pathParameters['saveId'] ?? ''),
    ),
    GoRoute(
      path: AppRoutePaths.seasonMemory,
      name: 'seasonMemory',
      builder: (BuildContext context, GoRouterState state) =>
          SeasonMemoryPage(saveId: state.pathParameters['saveId'] ?? ''),
    ),
  ],
);

/// 应用路由实例。
final GoRouter appRouter = createAppRouter();
