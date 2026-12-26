import 'package:drift/drift.dart';

/// `animal_petted_event_details`：家畜/宠物摸摸详情（1:1）。
class AnimalPettedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get animalTypeId => text()();

  TextColumn get animalTypeName => text()();

  TextColumn get animalName => text()();

  TextColumn get animalUniqueId => text()();

  IntColumn get friendshipBefore => integer()();

  IntColumn get friendshipAfter => integer()();
}
