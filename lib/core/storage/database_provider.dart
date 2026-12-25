import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/core/storage/app_database.dart';
import 'package:stardew_valley_life_log_app/core/storage/database_connection.dart';

/// 数据库连接 Provider。
///
/// 测试中可 override 为 `NativeDatabase.memory()` 等内存连接。
final Provider<QueryExecutor> databaseConnectionProvider =
    Provider<QueryExecutor>((ref) => openAppDatabaseConnection());

/// 应用数据库 Provider：首次读取时打开数据库，Provider 销毁时自动关闭。
final Provider<AppDatabase> appDatabaseProvider = Provider<AppDatabase>((ref) {
  final AppDatabase database = AppDatabase(
    ref.watch(databaseConnectionProvider),
  );
  ref.onDispose(database.close);
  return database;
});
