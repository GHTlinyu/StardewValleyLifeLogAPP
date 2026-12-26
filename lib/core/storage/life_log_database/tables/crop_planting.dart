import 'package:drift/drift.dart';

/// `crop_planting_event_details`：农作物种植详情（1:1）。
class CropPlantingEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get seedId => text()();

  TextColumn get seedName => text()();

  BoolColumn get isGardenPot => boolean()();
}
