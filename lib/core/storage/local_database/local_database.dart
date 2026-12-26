import 'package:drift/drift.dart';

part 'local_database.g.dart';

/// 应用本地数据库。
///
/// 当前暂未定义数据表；后续按功能在 [DriftDatabase] 的 `tables` 中添加表定义，
/// 并提升 [schemaVersion] 及补充迁移逻辑。
@DriftDatabase()
class AppDatabase extends _$AppDatabase {
  /// 使用指定连接打开数据库。
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
