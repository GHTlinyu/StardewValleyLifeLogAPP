import 'dart:io';

import 'package:sqlite3/sqlite3.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/errors/life_log_exception.dart';

/// 校验外部文件是否为合法的 `life_log.db`。
class LifeLogFileValidator {
  const LifeLogFileValidator();

  /// 只读打开并校验是否包含 `game_events` 表；校验失败抛出 [LifeLogException]。
  Future<void> validate(String path) async {
    final File file = File(path);
    if (!await file.exists()) {
      throw const LifeLogException(LifeLogErrorCode.fileNotFound);
    }

    Database? database;
    try {
      database = sqlite3.open(path, mode: OpenMode.readOnly);

      final bool hasGameEvents = database
          .select(
            "SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'game_events'",
          )
          .isNotEmpty;
      if (!hasGameEvents) {
        throw const LifeLogException(
          LifeLogErrorCode.incompatibleSchema,
          details: 'missing table: game_events',
        );
      }
    } on LifeLogException {
      rethrow;
    } catch (error) {
      throw LifeLogException(LifeLogErrorCode.invalidFile, details: error);
    } finally {
      database?.close();
    }
  }
}
