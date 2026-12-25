import 'package:drift/drift.dart';

/// `crop_harvest_event_details`：农作物收获详情（1:1）。
class CropHarvestEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get harvestType => text()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();
}
