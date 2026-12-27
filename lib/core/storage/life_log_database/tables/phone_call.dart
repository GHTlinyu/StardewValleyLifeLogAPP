import 'package:drift/drift.dart';

/// `phone_call_event_details`：通电话详情（1:1）。
class PhoneCallEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get npcId => text().nullable()();

  TextColumn get npcName => text().nullable()();

  TextColumn get actionId => text()();

  TextColumn get actionName => text()();
}
