import 'package:drift/drift.dart';

/// `hoe_digging_event_details`：锄头挖掘详情（1:1）。
class HoeDiggingEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  IntColumn get hoeLevel => integer()();

  RealColumn get staminaCost => real()();

  BoolColumn get isCharged => boolean()();
}

/// `hoe_digging_event_drops`：锄头挖掘掉落记录（1:N）。
class HoeDiggingEventDrops extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();
}
