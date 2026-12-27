import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_activity_category.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_activity_features.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event_details.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/rules/activity_rules.dart';

/// 次要活动需要达到的有效次数下限。
const int _minSecondaryActivityCount = 2;

/// 次要活动次数达到主要活动次数的比例阈值（60%）。
const int _secondaryActivityRatioPercent = 60;

/// 提取每日活动特征：活动分类次数与各项统计指标。
DailyActivityFeatures extractDailyActivityFeatures(List<DailyEvent> events) {
  final Map<DailyActivityCategory, int> activityCounts =
      <DailyActivityCategory, int>{};
  final Set<String> interactedNpcNames = <String>{};

  int dialogueCount = 0;
  int giftCount = 0;
  int heartEventCount = 0;
  int plantingCount = 0;
  int tillageCount = 0;
  int wateringCount = 0;
  int fertilizingCount = 0;
  int harvestCount = 0;
  int animalPettedCount = 0;
  int animalProduceCount = 0;
  int artisanGoodsCount = 0;
  int treeChoppedCount = 0;
  int oreMinedCount = 0;
  int monsterDefeatedCount = 0;
  int bombCount = 0;
  int forageCount = 0;
  int fishAttemptCount = 0;
  int fishSuccessCount = 0;
  int fishCaughtQuantity = 0;
  int digCount = 0;
  int trashSearchCount = 0;
  int purchaseCount = 0;
  int saleCount = 0;
  int spentGold = 0;
  int saleGold = 0;
  int skillUpCount = 0;
  int questCompletedCount = 0;
  int questFailedCount = 0;
  int museumDonationCount = 0;
  int milestoneCount = 0;
  int craftedCount = 0;
  int cookedCount = 0;
  int faintedCount = 0;
  int outfitChangeCount = 0;
  int tvWatchedCount = 0;
  int homeDecorationCount = 0;
  int calendarViewedCount = 0;
  int phoneCallCount = 0;

  for (final DailyEvent event in events) {
    final EventActivityRule? activityRule = matchActivityRule(event);
    if (activityRule != null && activityRule.countsAsActivity) {
      activityCounts.update(
        activityRule.category,
        (int count) => count + 1,
        ifAbsent: () => 1,
      );
    }

    switch (event.eventType) {
      case 'npc_dialogue':
        dialogueCount++;
        final DailyEventDetails? details = event.details;
        if (details is NpcDialogueDetails) {
          _addNpcName(interactedNpcNames, details.npcName);
        }
      case 'npc_gift':
        giftCount++;
        final DailyEventDetails? details = event.details;
        if (details is NpcGiftDetails) {
          _addNpcName(interactedNpcNames, details.npcName);
        }
      case 'npc_heart_event':
        heartEventCount++;
      case 'crop_planting':
      case 'tree_planting':
      case 'grass_planting':
        plantingCount++;
      case 'hoe_digging':
        if (event.category == 'tillage') {
          tillageCount++;
        } else {
          digCount++;
        }
      case 'crop_watering':
        wateringCount++;
      case 'crop_fertilizing':
        fertilizingCount++;
      case 'crop_harvest':
        harvestCount++;
      case 'animal_petted':
        animalPettedCount++;
      case 'animal_produce_collected':
        animalProduceCount++;
      case 'artisan_goods_harvest':
        artisanGoodsCount++;
      case 'tree_chopped':
        treeChoppedCount++;
      case 'ore_mined':
        oreMinedCount++;
      case 'monster_defeated':
        monsterDefeatedCount++;
      case 'bomb_exploded':
        bombCount++;
      case 'forage_collected':
        forageCount++;
      case 'fish_caught':
        fishAttemptCount++;
        if (event.category == 'success') {
          fishSuccessCount++;
          final DailyEventDetails? details = event.details;
          if (details is FishCaughtDetails) {
            fishCaughtQuantity += details.quantity;
          }
        }
      case 'trash_can_search':
        trashSearchCount++;
      case 'item_purchased':
        purchaseCount++;
        final DailyEventDetails? details = event.details;
        if (details is ItemFlowDetails) {
          spentGold += details.totalPrice;
        }
      case 'item_sold':
        saleCount++;
        final DailyEventDetails? details = event.details;
        if (details is ItemFlowDetails) {
          saleGold += details.totalPrice;
        }
      case 'skill_level_up':
        skillUpCount++;
      case 'quest_event':
        final DailyEventDetails? details = event.details;
        if (details is QuestDetails) {
          if (details.status == 'completed') {
            questCompletedCount++;
          } else if (details.status == 'failed') {
            questFailedCount++;
          }
        }
      case 'museum_donation_event':
        museumDonationCount++;
      case 'milestone_event':
        milestoneCount++;
      case 'item_crafted':
        craftedCount++;
      case 'item_cooked':
        cookedCount++;
      case 'player_fainted':
        faintedCount++;
      case 'player_outfit_changed':
        outfitChangeCount++;
      case 'tv_watched':
        tvWatchedCount++;
      case 'home_decoration':
        homeDecorationCount++;
      case 'calendar_viewed':
        calendarViewedCount++;
      case 'phone_call':
        phoneCallCount++;
    }
  }

  final List<MapEntry<DailyActivityCategory, int>> rankedEntries =
      activityCounts.entries.toList()..sort((
        MapEntry<DailyActivityCategory, int> a,
        MapEntry<DailyActivityCategory, int> b,
      ) {
        final int byCount = b.value.compareTo(a.value);
        return byCount != 0 ? byCount : a.key.index.compareTo(b.key.index);
      });
  final List<DailyActivityCategory> rankedActivities = rankedEntries
      .map((MapEntry<DailyActivityCategory, int> entry) => entry.key)
      .toList(growable: false);

  DailyActivityCategory? primaryActivity;
  DailyActivityCategory? secondaryActivity;
  if (rankedEntries.isNotEmpty) {
    primaryActivity = rankedEntries.first.key;
    if (rankedEntries.length > 1) {
      final int primaryCount = rankedEntries.first.value;
      final int secondaryCount = rankedEntries[1].value;
      if (secondaryCount >= _minSecondaryActivityCount &&
          secondaryCount * 100 >=
              primaryCount * _secondaryActivityRatioPercent) {
        secondaryActivity = rankedEntries[1].key;
      }
    }
  }

  return DailyActivityFeatures(
    totalEvents: events.length,
    activityCounts: Map.unmodifiable(activityCounts),
    rankedActivities: List.unmodifiable(rankedActivities),
    primaryActivity: primaryActivity,
    secondaryActivity: secondaryActivity,
    interactedNpcNames: Set.unmodifiable(interactedNpcNames),
    dialogueCount: dialogueCount,
    giftCount: giftCount,
    heartEventCount: heartEventCount,
    plantingCount: plantingCount,
    tillageCount: tillageCount,
    wateringCount: wateringCount,
    fertilizingCount: fertilizingCount,
    harvestCount: harvestCount,
    animalPettedCount: animalPettedCount,
    animalProduceCount: animalProduceCount,
    artisanGoodsCount: artisanGoodsCount,
    treeChoppedCount: treeChoppedCount,
    oreMinedCount: oreMinedCount,
    monsterDefeatedCount: monsterDefeatedCount,
    bombCount: bombCount,
    forageCount: forageCount,
    fishAttemptCount: fishAttemptCount,
    fishSuccessCount: fishSuccessCount,
    fishCaughtQuantity: fishCaughtQuantity,
    digCount: digCount,
    trashSearchCount: trashSearchCount,
    purchaseCount: purchaseCount,
    saleCount: saleCount,
    spentGold: spentGold,
    saleGold: saleGold,
    skillUpCount: skillUpCount,
    questCompletedCount: questCompletedCount,
    questFailedCount: questFailedCount,
    museumDonationCount: museumDonationCount,
    milestoneCount: milestoneCount,
    craftedCount: craftedCount,
    cookedCount: cookedCount,
    faintedCount: faintedCount,
    outfitChangeCount: outfitChangeCount,
    tvWatchedCount: tvWatchedCount,
    homeDecorationCount: homeDecorationCount,
    calendarViewedCount: calendarViewedCount,
    phoneCallCount: phoneCallCount,
  );
}

void _addNpcName(Set<String> names, String name) {
  final String trimmed = name.trim();
  if (trimmed.isNotEmpty) {
    names.add(trimmed);
  }
}
