import 'package:drift/drift.dart';

/// `home_decoration_event_details`：装修详情（1:1）。
class HomeDecorationEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();
}
