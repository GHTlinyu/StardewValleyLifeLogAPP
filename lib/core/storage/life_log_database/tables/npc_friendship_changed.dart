import 'package:drift/drift.dart';

/// `npc_friendship_changed_event_details`：NPC 好感度变化详情（1:1）。
class NpcFriendshipChangedEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get npcId => text()();

  TextColumn get npcName => text()();

  IntColumn get friendshipBefore => integer()();

  IntColumn get friendshipAfter => integer()();

  IntColumn get friendshipChange => integer()();

  TextColumn get changeReason => text()();
}
