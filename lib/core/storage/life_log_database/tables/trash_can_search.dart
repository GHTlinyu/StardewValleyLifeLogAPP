import 'package:drift/drift.dart';

/// `trash_can_search_event_details`：翻垃圾桶详情（1:1）。
class TrashCanSearchEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get trashCanId => text()();

  TextColumn get itemId => text().nullable()();

  TextColumn get itemName => text().nullable()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();

  BoolColumn get isMegaSuccess => boolean()();

  BoolColumn get isDoubleMegaSuccess => boolean()();

  TextColumn get witnessNpcId => text().nullable()();

  TextColumn get witnessNpcName => text().nullable()();

  IntColumn get friendshipChange => integer().nullable()();
}
