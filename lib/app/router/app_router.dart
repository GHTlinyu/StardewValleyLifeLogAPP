import 'package:go_router/go_router.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/home_page.dart';
import 'package:stardew_valley_life_log_app/features/user/presentation/user_page.dart';

/// 应用路由路径常量。
abstract final class AppRoutePaths {
  static const String home = '/';
  static const String user = '/user';
}

/// 创建应用路由实例。
GoRouter createAppRouter() => GoRouter(
  initialLocation: AppRoutePaths.home,
  routes: <RouteBase>[
    GoRoute(
      path: AppRoutePaths.home,
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: AppRoutePaths.user,
      name: 'user',
      builder: (context, state) => const UserPage(),
    ),
  ],
);

/// 应用路由实例。
final GoRouter appRouter = createAppRouter();
