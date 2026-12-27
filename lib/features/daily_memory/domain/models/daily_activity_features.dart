import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_activity_category.dart';

/// 每日活动特征：由事件统计与规则识别得到，供概览文案与时间轴文案使用。
class DailyActivityFeatures {
  const DailyActivityFeatures({
    this.totalEvents = 0,
    this.activityCounts = const <DailyActivityCategory, int>{},
    this.rankedActivities = const <DailyActivityCategory>[],
    this.primaryActivity,
    this.secondaryActivity,
    this.interactedNpcNames = const <String>{},
    this.dialogueCount = 0,
    this.giftCount = 0,
    this.heartEventCount = 0,
    this.plantingCount = 0,
    this.tillageCount = 0,
    this.wateringCount = 0,
    this.fertilizingCount = 0,
    this.harvestCount = 0,
    this.animalPettedCount = 0,
    this.animalProduceCount = 0,
    this.artisanGoodsCount = 0,
    this.treeChoppedCount = 0,
    this.oreMinedCount = 0,
    this.monsterDefeatedCount = 0,
    this.bombCount = 0,
    this.forageCount = 0,
    this.fishAttemptCount = 0,
    this.fishSuccessCount = 0,
    this.fishCaughtQuantity = 0,
    this.digCount = 0,
    this.trashSearchCount = 0,
    this.purchaseCount = 0,
    this.saleCount = 0,
    this.spentGold = 0,
    this.saleGold = 0,
    this.skillUpCount = 0,
    this.questCompletedCount = 0,
    this.questFailedCount = 0,
    this.museumDonationCount = 0,
    this.milestoneCount = 0,
    this.craftedCount = 0,
    this.cookedCount = 0,
    this.faintedCount = 0,
    this.outfitChangeCount = 0,
    this.tvWatchedCount = 0,
    this.homeDecorationCount = 0,
    this.calendarViewedCount = 0,
    this.phoneCallCount = 0,
  });

  final int totalEvents;

  /// 各活动分类命中的活动次数（不含被动/衍生事件）。
  final Map<DailyActivityCategory, int> activityCounts;

  /// 按活动次数从高到低排序的活动分类（只包含次数大于 0 的分类）。
  final List<DailyActivityCategory> rankedActivities;
  final DailyActivityCategory? primaryActivity;
  final DailyActivityCategory? secondaryActivity;

  final Set<String> interactedNpcNames;
  final int dialogueCount;
  final int giftCount;
  final int heartEventCount;

  final int plantingCount;
  final int tillageCount;
  final int wateringCount;
  final int fertilizingCount;
  final int harvestCount;
  final int animalPettedCount;
  final int animalProduceCount;
  final int artisanGoodsCount;
  final int treeChoppedCount;

  final int oreMinedCount;
  final int monsterDefeatedCount;
  final int bombCount;

  final int forageCount;
  final int fishAttemptCount;
  final int fishSuccessCount;
  final int fishCaughtQuantity;
  final int digCount;
  final int trashSearchCount;

  final int purchaseCount;
  final int saleCount;
  final int spentGold;
  final int saleGold;

  final int skillUpCount;
  final int questCompletedCount;
  final int questFailedCount;
  final int museumDonationCount;
  final int milestoneCount;

  final int craftedCount;
  final int cookedCount;

  final int faintedCount;

  final int outfitChangeCount;
  final int tvWatchedCount;
  final int homeDecorationCount;
  final int calendarViewedCount;
  final int phoneCallCount;

  int get animalCareCount => animalPettedCount + animalProduceCount;
}
