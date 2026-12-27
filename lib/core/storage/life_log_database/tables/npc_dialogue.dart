import 'package:drift/drift.dart';

/// `npc_dialogue_event_details`：NPC 对话详情（1:1）。
class NpcDialogueEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get npcName => text()();

  TextColumn get npcDisplayName => text()();

  TextColumn get dialogueText => text()();
}
