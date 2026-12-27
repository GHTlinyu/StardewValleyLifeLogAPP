import 'package:drift/drift.dart';

/// `museum_donation_event_details`：博物馆捐赠详情（1:1）。
class MuseumDonationEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();
}

/// `museum_donation_event_reward`：博物馆捐赠奖励记录（1:N，表名为单数）。
@DataClassName('MuseumDonationReward')
class MuseumDonationEventReward extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get rewardId => text()();

  TextColumn get rewardItemId => text().nullable()();

  TextColumn get rewardItemName => text().nullable()();

  IntColumn get quantity => integer()();
}
