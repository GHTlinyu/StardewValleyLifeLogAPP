import 'package:drift/drift.dart';

/// `item_crafted_event_details`：手工制作详情（1:1）。
class ItemCraftedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();
}
