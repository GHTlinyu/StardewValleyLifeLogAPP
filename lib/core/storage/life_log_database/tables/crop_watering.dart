import 'package:drift/drift.dart';

/// `crop_watering_event_details`：农作物浇水详情（1:1）。
class CropWateringEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get cropItemId => text().nullable()();

  TextColumn get cropItemName => text().nullable()();

  IntColumn get canLevel => integer()();

  BoolColumn get isCharged => boolean()();

  RealColumn get staminaCost => real()();

  BoolColumn get isGardenPot => boolean()();
}
