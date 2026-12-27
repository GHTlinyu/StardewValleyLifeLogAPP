import 'package:drift/drift.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database.dart'
    as drift_db;

/// 首页存档列表仓库：查询 `life_log.db` 中的存档归档。
class LifeLogHomeRepository {
  const LifeLogHomeRepository(this._database);

  final drift_db.LifeLogDatabase _database;

  /// 查询归类后的存档 ID 列表（去重、忽略空值，按最近事件时间倒序）。
  Future<List<String>> loadSaveIds() async {
    final List<QueryRow> rows = await _database
        .customSelect(
          "SELECT save_id FROM game_events "
          "WHERE save_id <> '' "
          'GROUP BY save_id '
          'ORDER BY MAX(occurred_at) DESC, MAX(id) DESC',
          readsFrom: <TableInfo<Table, dynamic>>{_database.gameEvents},
        )
        .get();
    return rows.map((QueryRow row) => row.read<String>('save_id')).toList();
  }
}
