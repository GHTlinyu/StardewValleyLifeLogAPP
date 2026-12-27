import 'package:drift/drift.dart';

/// `npc_heart_event_details`：NPC 红心事件详情（1:N，多 NPC 事件一条事件对应多条详情）。
class NpcHeartEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get npcId => text()();

  TextColumn get npcName => text()();

  IntColumn get heartPoints => integer()();

  IntColumn get heartLevelEvent => integer()();
}
