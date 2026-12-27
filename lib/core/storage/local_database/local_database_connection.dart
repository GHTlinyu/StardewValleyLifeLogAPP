import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:stardew_valley_life_log_app/core/storage/local_database/local_database.dart';

/// 本地数据库文件名（不含扩展名）。
const String localDatabaseName = 'stardew_valley_life_log';

/// 本地数据库 Drift 入口：打开应用自有数据库。
///
/// 原生平台使用 [driftDatabase] 打开应用文档目录下的 `<name>.sqlite`；
/// 测试场景可通过 [connection] 传入 `NativeDatabase.memory()` 等自定义连接，
/// 无需调用默认文件连接。
AppDatabase openLocalDatabase({QueryExecutor? connection}) {
  return AppDatabase(connection ?? driftDatabase(name: localDatabaseName));
}

/// 关闭本地数据库。
Future<void> closeLocalDatabase(AppDatabase database) => database.close();
