import 'dart:io';

import 'package:sqlite3/sqlite3.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_exception.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_schema.dart';

/// 校验外部文件是否为合法的 `life_log.db`。
class LifeLogFileValidator {
  const LifeLogFileValidator();

  /// 只读打开并校验数据库文件；校验失败抛出 [LifeLogException]。
  Future<void> validate(String path) async {
    final File file = File(path);
    if (!await file.exists()) {
      throw const LifeLogException(LifeLogErrorCode.fileNotFound);
    }

    Database? database;
    try {
      database = sqlite3.open(path, mode: OpenMode.readOnly);

      final Set<String> tableNames = database
          .select("SELECT name FROM sqlite_master WHERE type = 'table'")
          .map((Row row) => row['name'] as String)
          .toSet();

      if (!tableNames.contains('game_events')) {
        throw const LifeLogException(
          LifeLogErrorCode.incompatibleSchema,
          details: 'missing table: game_events',
        );
      }

      final List<String> missingTables = lifeLogExpectedTableNames
          .where((String table) => !tableNames.contains(table))
          .toList();
      if (missingTables.isNotEmpty) {
        throw LifeLogException(
          LifeLogErrorCode.incompatibleSchema,
          details: 'missing tables: ${missingTables.join(', ')}',
        );
      }

      final Set<String> columns = database
          .select('PRAGMA table_info(game_events)')
          .map((Row row) => row['name'] as String)
          .toSet();
      final List<String> missingColumns = lifeLogGameEventColumns
          .where((String column) => !columns.contains(column))
          .toList();
      if (missingColumns.isNotEmpty) {
        throw LifeLogException(
          LifeLogErrorCode.incompatibleSchema,
          details: 'missing game_events columns: ${missingColumns.join(', ')}',
        );
      }

      database.select('SELECT COUNT(*) AS count FROM game_events');
    } on LifeLogException {
      rethrow;
    } catch (error) {
      throw LifeLogException(LifeLogErrorCode.invalidFile, details: error);
    } finally {
      database?.close();
    }
  }
}
