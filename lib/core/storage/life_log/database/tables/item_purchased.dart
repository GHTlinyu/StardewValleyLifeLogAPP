import 'package:drift/drift.dart';

/// `item_purchased_event_details`：物品购买详情（1:1）。
class ItemPurchasedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();

  IntColumn get unitPrice => integer()();

  IntColumn get totalPrice => integer()();

  TextColumn get shopId => text()();

  TextColumn get shopName => text()();
}
