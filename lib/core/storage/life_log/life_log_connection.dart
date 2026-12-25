import 'package:drift/drift.dart' show QueryExecutor;
import 'package:drift/native.dart' show NativeDatabase;
import 'package:sqlite3/sqlite3.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/database/life_log_database.dart';

/// 使用 `sqlite3` 以只读方式打开 `life_log.db`，并包装为 Drift 强类型数据库。
///
/// 外部数据库不接受 Drift 写入/迁移，所有表定义仅用于强类型查询。
LifeLogDatabase openLifeLogDatabaseReadOnly(String path) {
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
