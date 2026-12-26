import 'package:drift/drift.dart';

/// `ore_mined_event_details`：挖矿详情（1:1）。
class OreMinedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get stoneId => text()();

  TextColumn get stoneType => text()();

  IntColumn get pickaxeLevel => integer()();
}

/// `ore_mined_event_drops`：挖矿掉落记录（1:N）。
class OreMinedEventDrops extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();
}
