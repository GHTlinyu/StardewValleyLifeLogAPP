import 'package:drift/drift.dart';

/// `grass_planting_event_details`：草籽种植详情（1:1）。
class GrassPlantingEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();
}
