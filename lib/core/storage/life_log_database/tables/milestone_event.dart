import 'package:drift/drift.dart';

/// `milestone_event_details`：里程碑事件详情（1:1）。
class MilestoneEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  IntColumn get bundleId => integer().nullable()();

  TextColumn get bundleName => text().nullable()();

  IntColumn get areaId => integer().nullable()();

  TextColumn get areaName => text().nullable()();

  TextColumn get projectId => text().nullable()();

  TextColumn get projectName => text().nullable()();
}

/// `milestone_event_rewards`：里程碑事件奖励记录（1:N）。
class MilestoneEventRewards extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get rewardType => text()();

  TextColumn get rewardId => text()();

  TextColumn get rewardName => text()();

  IntColumn get quantity => integer()();

  IntColumn get quality => integer()();
}
