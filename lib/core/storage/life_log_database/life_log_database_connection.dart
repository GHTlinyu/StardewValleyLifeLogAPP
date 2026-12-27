import 'package:drift/drift.dart' show QueryExecutor, driftRuntimeOptions;
import 'package:drift/native.dart' show NativeDatabase;
import 'package:sqlite3/sqlite3.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database.dart';

/// 上传的 `life_log.db` 的 Drift 入口：以只读方式打开指定路径并包装为 Drift 数据库。
///
/// 外部数据库不接受 Drift 写入/迁移，所有表定义仅用于强类型查询。
LifeLogDatabase openLifeLogDatabase(String path) {
  // 首页常驻连接与每日记忆 / 季节回忆页面会各自打开独立的只读连接。
  // 本应用对 life_log.db 只做只读查询、不会写入，SQLite 允许多个只读连接并存，
  // 不存在写入竞争，因此关闭 Drift 针对同一进程多数据库实例的通用警告。
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  final Database rawDatabase = sqlite3.open(path, mode: OpenMode.readOnly);
  try {
    final QueryExecutor executor = NativeDatabase.opened(
      rawDatabase,
      enableMigrations: false,
    );
    return LifeLogDatabase(executor);
  } catch (_) {
    rawDatabase.close();
    rethrow;
  }
}

/// 关闭通过 [openLifeLogDatabase] 打开的数据库。
Future<void> closeLifeLogDatabase(LifeLogDatabase database) => database.close();
