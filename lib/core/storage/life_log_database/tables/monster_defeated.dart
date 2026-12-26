import 'package:drift/drift.dart';

/// `monster_defeated_event_details`：怪物击败详情（1:1）。
class MonsterDefeatedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get monsterId => text()();

  TextColumn get monsterName => text()();

  IntColumn get floorLevel => integer().nullable()();

  TextColumn get weapon => text().nullable()();

  TextColumn get weaponId => text().nullable()();

  IntColumn get weaponLevel => integer()();
}

/// `monster_defeated_event_drops`：怪物击败掉落记录（1:N）。
class MonsterDefeatedEventDrops extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();
}
