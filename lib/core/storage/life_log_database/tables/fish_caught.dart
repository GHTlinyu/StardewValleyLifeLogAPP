import 'package:drift/drift.dart';

/// `fish_caught_event_details`：钓鱼详情（1:1）。
class FishCaughtEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text().nullable()();

  TextColumn get itemName => text().nullable()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();

  IntColumn get fishSize => integer().nullable()();

  BoolColumn get isPerfect => boolean()();

  BoolColumn get hasTreasure => boolean()();

  RealColumn get durationSeconds => real().nullable()();
}

/// `fish_caught_event_treasures`：钓鱼宝箱物品记录（1:N）。
class FishCaughtEventTreasures extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();
}
