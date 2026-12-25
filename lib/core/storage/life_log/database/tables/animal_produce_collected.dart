import 'package:drift/drift.dart';

/// `animal_produce_collected_event_details`：家畜产物收集详情（1:1）。
class AnimalProduceCollectedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();

  TextColumn get animalTypeId => text().nullable()();

  TextColumn get animalTypeName => text().nullable()();

  TextColumn get animalName => text().nullable()();

  TextColumn get animalUniqueId => text().nullable()();
}
