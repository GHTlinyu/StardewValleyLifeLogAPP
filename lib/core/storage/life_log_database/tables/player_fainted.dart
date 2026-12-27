import 'package:drift/drift.dart';

/// `player_fainted_event_details`：玩家晕倒/击倒详情（1:1）。
class PlayerFaintedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  IntColumn get floorLevel => integer().nullable()();

  TextColumn get monsterId => text().nullable()();

  TextColumn get monsterName => text().nullable()();

  RealColumn get stamina => real()();

  IntColumn get health => integer()();
}

/// `player_fainted_event_lost_items`：玩家晕倒/击倒损失物品记录（1:N）。
class PlayerFaintedEventLostItems extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();
}
