import 'package:drift/drift.dart';

/// `quest_event_details`：任务事件详情（1:1）。
class QuestEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get questId => text()();

  TextColumn get questName => text()();

  TextColumn get questDescription => text()();

  TextColumn get currentObjective => text()();

  TextColumn get npcId => text().nullable()();

  TextColumn get npcName => text().nullable()();

  TextColumn get status => text()();
}

/// `quest_event_rewards`：任务事件奖励记录（1:N）。
class QuestEventRewards extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get rewardType => text()();

  TextColumn get rewardId => text().nullable()();

  TextColumn get rewardName => text().nullable()();

  IntColumn get quantity => integer()();
}
