import 'package:drift/drift.dart';

/// `tree_planting_event_details`：树苗种植详情（1:1）。
class TreePlantingEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  BoolColumn get isGardenPot => boolean()();
}
