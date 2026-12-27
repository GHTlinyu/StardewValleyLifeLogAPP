import 'package:drift/drift.dart';

/// `item_cooked_event_details`：烹饪详情（1:1）。
class ItemCookedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();
}
