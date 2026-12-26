import 'package:drift/drift.dart';

/// `skill_level_up_event_details`：玩家技能升级详情（1:1）。
class SkillLevelUpEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get skillId => text()();

  TextColumn get skillName => text()();

  IntColumn get levelBefore => integer()();

  IntColumn get levelAfter => integer()();

  IntColumn get professionId => integer().nullable()();

  TextColumn get professionName => text().nullable()();
}
