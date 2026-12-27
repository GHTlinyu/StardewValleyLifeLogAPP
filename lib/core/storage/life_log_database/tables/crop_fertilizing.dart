import 'package:drift/drift.dart';

/// `crop_fertilizing_event_details`：农作物施肥详情（1:1）。
class CropFertilizingEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get fertilizerId => text()();

  TextColumn get fertilizerName => text()();

  TextColumn get cropItemId => text().nullable()();

  TextColumn get cropItemName => text().nullable()();

  BoolColumn get isGardenPot => boolean()();
}
