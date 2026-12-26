import 'package:drift/drift.dart';

/// `npc_gift_event_details`：NPC 送礼详情（1:1）。
class NpcGiftEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get npcId => text()();

  TextColumn get npcName => text()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quality => integer()();

  TextColumn get reaction => text()();

  TextColumn get responseText => text().nullable()();
}
