import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

/// 默认数据库文件名（不含扩展名）。
const String defaultDatabaseName = 'stardew_valley_life_log';

/// 打开应用数据库的默认连接。
///
/// 原生平台使用 [driftDatabase]，数据库文件位于应用文档目录下的
/// `<name>.sqlite`；测试中可直接使用 `NativeDatabase.memory()` 构造数据库，
/// 无需调用此方法。
QueryExecutor openAppDatabaseConnection() {
  return driftDatabase(name: defaultDatabaseName);
}
