import 'package:drift/drift.dart';

/// `item_sold_event_details`：物品出售详情（1:1）。
class ItemSoldEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();

  IntColumn get unitPrice => integer()();

  IntColumn get totalPrice => integer()();

  TextColumn get channel => text()();

  TextColumn get shopId => text().nullable()();

  TextColumn get shopName => text().nullable()();
}
