import 'package:drift/drift.dart';

/// `tree_chopped_event_details`：伐木详情（1:1）。
class TreeChoppedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get treeType => text()();
}

/// `tree_chopped_event_drops`：伐木掉落记录（1:N）。
class TreeChoppedEventDrops extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();
}
