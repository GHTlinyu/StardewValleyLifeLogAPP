import 'package:drift/drift.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database.dart'
    as drift_db;
import 'package:stardew_valley_life_log_app/features/home/domain/models/life_log_save_summary.dart';

/// 首页存档列表仓库：查询 `life_log.db` 中的存档归档。
class LifeLogHomeRepository {
  const LifeLogHomeRepository(this._database);

  final drift_db.LifeLogDatabase _database;

  /// 查询存档摘要列表（去重、忽略空值，按最近事件时间倒序）。
  ///
  /// 每条摘要附带该存档第一条事件（按发生时间、事件 ID 升序）的游戏日期、
  /// 游戏内时间与现实发生时间。
  Future<List<LifeLogSaveSummary>> loadSaves() async {
    final List<QueryRow> rows = await _database
        .customSelect(
          'SELECT save_id, game_day, game_time, occurred_at '
          'FROM game_events ge '
          "WHERE save_id <> '' "
          'AND ge.id = ('
          'SELECT first.id FROM game_events first '
          'WHERE first.save_id = ge.save_id '
          'ORDER BY first.occurred_at ASC, first.id ASC '
          'LIMIT 1'
          ') '
          'ORDER BY '
          '(SELECT MAX(last.occurred_at) FROM game_events last '
          'WHERE last.save_id = ge.save_id) DESC, '
          '(SELECT MAX(last.id) FROM game_events last '
          'WHERE last.save_id = ge.save_id) DESC',
          readsFrom: <TableInfo<Table, dynamic>>{_database.gameEvents},
        )
        .get();
    return rows
        .map(
          (QueryRow row) => LifeLogSaveSummary(
            saveId: row.read<String>('save_id'),
            firstGameDay: row.read<String>('game_day'),
            firstGameTime: row.read<String>('game_time'),
            firstOccurredAt: row.read<String>('occurred_at'),
          ),
        )
        .toList(growable: false);
  }
}
