import 'package:drift/drift.dart';

/// `artisan_goods_harvest_event_details`：手工制品收获详情（1:1）。
class ArtisanGoodsHarvestEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();

  TextColumn get machineId => text()();

  TextColumn get machineName => text()();
}
