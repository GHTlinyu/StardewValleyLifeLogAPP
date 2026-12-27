import 'package:drift/drift.dart';

/// `player_outfit_changed_event_details`：玩家穿搭详情（1:1）。
class PlayerOutfitChangedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text().nullable()();

  TextColumn get itemName => text().nullable()();

  TextColumn get previousItemId => text().nullable()();

  TextColumn get previousItemName => text().nullable()();
}
