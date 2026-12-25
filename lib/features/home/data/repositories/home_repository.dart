import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/core/storage/app_database.dart';
import 'package:stardew_valley_life_log_app/core/storage/database_provider.dart';

/// 首页数据仓库。
///
/// 目前仅作为首页数据访问的底座，具体的日志数据查询与监听逻辑待后续完善。
class HomeRepository {
  const HomeRepository(this.database);

  /// 应用数据库实例，供后续实现查询逻辑使用。
  final AppDatabase database;
}

/// 首页数据仓库 Provider。
final Provider<HomeRepository> homeRepositoryProvider =
    Provider<HomeRepository>((ref) {
      return HomeRepository(ref.watch(appDatabaseProvider));
    });
