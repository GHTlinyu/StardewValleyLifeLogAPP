import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_domain_stats.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event_details.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_npc_review.dart';

/// NPC 关系回顾中增长 / 下降榜单的最大展示数量。
const int maxSeasonNpcRankings = 3;

/// 次要领域需要达到的有效活动次数下限。
const int _minSecondaryDomainCount = 2;

/// 次要领域活动次数达到主要领域的比例阈值（60%）。
const int _secondaryDomainRatioPercent = 60;

/// 季节统计提取结果。
class SeasonStatsResult {
  const SeasonStatsResult({
    required this.farming,
    required this.mining,
    required this.social,
    required this.economy,
    required this.exploration,
    required this.growth,
    required this.leisure,
    required this.npcReview,
    required this.rankedDomains,
    required this.primaryDomain,
    required this.secondaryDomain,
  });

  final SeasonFarmingStats farming;
  final SeasonMiningStats mining;
  final SeasonSocialStats social;
  final SeasonEconomyStats economy;
  final SeasonExplorationStats exploration;
  final SeasonGrowthStats growth;
  final SeasonLeisureStats leisure;
  final SeasonNpcReview npcReview;
  final List<SeasonLifeDomain> rankedDomains;
  final SeasonLifeDomain? primaryDomain;
  final SeasonLifeDomain? secondaryDomain;
}

/// 提取季节各生活领域统计、领域排序与 NPC 关系回顾数据。
SeasonStatsResult extractSeasonStats(List<SeasonEvent> events) {
  int cropPlantingCount = 0;
  int grassPlantingCount = 0;
  int treePlantingCount = 0;
  int wateringCount = 0;
  int fertilizingCount = 0;
  int tillageCount = 0;
  int harvestCount = 0;
  int harvestItemQuantity = 0;
  int treeChoppedCount = 0;
  int animalPettedCount = 0;
  int animalProduceCount = 0;
  int artisanGoodsCount = 0;
  int craftedCount = 0;
  int cookedCount = 0;

  int oreMinedCount = 0;
  int monsterDefeatedCount = 0;
  int bombCount = 0;
  int faintedCount = 0;
  int? deepestMineFloor;

  int dialogueCount = 0;
  int giftCount = 0;
  int heartEventCount = 0;
  int phoneCallCount = 0;
  int friendshipGainTotal = 0;
  int friendshipLossTotal = 0;

  int purchaseCount = 0;
  int purchasedItemQuantity = 0;
  int spentGold = 0;
  int saleCount = 0;
  int soldItemQuantity = 0;
  int saleGold = 0;
  int otherGold = 0;

  int fishAttemptCount = 0;
  int fishSuccessCount = 0;
  int fishCaughtQuantity = 0;
  int forageCount = 0;
  int museumDonationCount = 0;
  int digCount = 0;
  int trashSearchCount = 0;

  int skillUpCount = 0;
  int questCompletedCount = 0;
  int questFailedCount = 0;
  int milestoneCount = 0;
  int outfitChangeCount = 0;
  int tvWatchedCount = 0;
  int homeDecorationCount = 0;
  int calendarViewedCount = 0;

  final Set<String> interactedNpcNames = <String>{};
  final Map<String, int> npcNetChanges = <String, int>{};
  final Map<String, String> npcDisplayNames = <String, String>{};
  final Map<String, String> npcIds = <String, String>{};

  void addNpcNetChange(SeasonFriendshipDetails details, int change) {
    final String name = details.npcName.trim();
    final String id = details.npcId.trim();
    if (name.isEmpty && id.isEmpty) {
      return;
    }
    final String key = id.isNotEmpty ? 'id:$id' : 'name:$name';
    npcNetChanges.update(
      key,
      (int current) => current + change,
      ifAbsent: () => change,
    );
    if (name.isNotEmpty) {
      npcDisplayNames[key] = name;
    }
    if (id.isNotEmpty) {
      npcIds[key] = id;
    }
  }

  String npcDisplayNameFor(String key) {
    return npcDisplayNames[key] ??
        npcIds[key] ??
        key.replaceFirst(RegExp(r'^(id|name):'), '');
  }

  void updateDeepestFloor(int? floor) {
    if (floor == null || floor <= 0) {
      return;
    }
    if (deepestMineFloor == null || floor > deepestMineFloor!) {
      deepestMineFloor = floor;
    }
  }

  void addNpcName(String name) {
    final String trimmed = name.trim();
    if (trimmed.isNotEmpty) {
      interactedNpcNames.add(trimmed);
    }
  }

  for (final SeasonEvent event in events) {
    final SeasonEventDetails? details = event.details;
    switch (event.eventType) {
      case 'crop_planting':
        cropPlantingCount++;
      case 'grass_planting':
        grassPlantingCount++;
      case 'tree_planting':
        treePlantingCount++;
      case 'crop_watering':
        wateringCount++;
      case 'crop_fertilizing':
        fertilizingCount++;
      case 'hoe_digging':
        if (event.category == 'tillage') {
          tillageCount++;
        } else {
          digCount++;
        }
      case 'crop_harvest':
        harvestCount++;
        if (details is SeasonCropHarvestDetails) {
          harvestItemQuantity += details.quantity;
        }
      case 'tree_chopped':
        treeChoppedCount++;
      case 'animal_petted':
        animalPettedCount++;
      case 'animal_produce_collected':
        animalProduceCount++;
      case 'artisan_goods_harvest':
        artisanGoodsCount++;
      case 'item_crafted':
        craftedCount++;
      case 'item_cooked':
        cookedCount++;
      case 'ore_mined':
        oreMinedCount++;
      case 'monster_defeated':
        monsterDefeatedCount++;
        if (details is SeasonMonsterDetails) {
          updateDeepestFloor(details.floorLevel);
        }
      case 'bomb_exploded':
        bombCount++;
      case 'player_fainted':
        faintedCount++;
        if (details is SeasonFaintedDetails) {
          updateDeepestFloor(details.floorLevel);
        }
      case 'npc_dialogue':
        dialogueCount++;
        if (details is SeasonNpcDetails) {
          addNpcName(details.npcName);
        }
      case 'npc_gift':
        giftCount++;
        if (details is SeasonNpcDetails) {
          addNpcName(details.npcName);
        }
      case 'npc_friendship_changed':
        if (details is SeasonFriendshipDetails) {
          final int change = details.friendshipChange;
          if (change > 0) {
            friendshipGainTotal += change;
          } else if (change < 0) {
            friendshipLossTotal += -change;
          }
          addNpcNetChange(details, change);
        }
      case 'npc_heart_event':
        heartEventCount++;
      case 'phone_call':
        phoneCallCount++;
      case 'player_outfit_changed':
        outfitChangeCount++;
      case 'tv_watched':
        tvWatchedCount++;
      case 'home_decoration':
        homeDecorationCount++;
      case 'calendar_viewed':
        calendarViewedCount++;
      case 'item_purchased':
        purchaseCount++;
        if (details is SeasonItemFlowDetails) {
          purchasedItemQuantity += details.quantity;
          spentGold += details.totalPrice;
        }
      case 'item_sold':
        saleCount++;
        if (details is SeasonItemFlowDetails) {
          soldItemQuantity += details.quantity;
          saleGold += details.totalPrice;
        }
      case 'fish_caught':
        fishAttemptCount++;
        if (event.category == 'success') {
          fishSuccessCount++;
          if (details is SeasonFishDetails) {
            fishCaughtQuantity += details.quantity;
          }
        }
      case 'forage_collected':
        forageCount++;
      case 'museum_donation_event':
        museumDonationCount++;
      case 'trash_can_search':
        trashSearchCount++;
      case 'skill_level_up':
        skillUpCount++;
      case 'quest_event':
        if (details is SeasonQuestDetails) {
          if (details.status == 'completed') {
            questCompletedCount++;
            otherGold += details.moneyReward;
          } else if (details.status == 'failed') {
            questFailedCount++;
          }
        }
      case 'milestone_event':
        milestoneCount++;
    }
  }

  final SeasonFarmingStats farming = SeasonFarmingStats(
    cropPlantingCount: cropPlantingCount,
    grassPlantingCount: grassPlantingCount,
    treePlantingCount: treePlantingCount,
    wateringCount: wateringCount,
    fertilizingCount: fertilizingCount,
    tillageCount: tillageCount,
    harvestCount: harvestCount,
    harvestItemQuantity: harvestItemQuantity,
    treeChoppedCount: treeChoppedCount,
    animalPettedCount: animalPettedCount,
    animalProduceCount: animalProduceCount,
    artisanGoodsCount: artisanGoodsCount,
    craftedCount: craftedCount,
    cookedCount: cookedCount,
  );
  final SeasonMiningStats mining = SeasonMiningStats(
    oreMinedCount: oreMinedCount,
    monsterDefeatedCount: monsterDefeatedCount,
    bombCount: bombCount,
    faintedCount: faintedCount,
    deepestMineFloor: deepestMineFloor,
  );
  final SeasonSocialStats social = SeasonSocialStats(
    dialogueCount: dialogueCount,
    giftCount: giftCount,
    heartEventCount: heartEventCount,
    phoneCallCount: phoneCallCount,
    friendshipGainTotal: friendshipGainTotal,
    friendshipLossTotal: friendshipLossTotal,
  );
  final SeasonEconomyStats economy = SeasonEconomyStats(
    purchaseCount: purchaseCount,
    purchasedItemQuantity: purchasedItemQuantity,
    spentGold: spentGold,
    saleCount: saleCount,
    soldItemQuantity: soldItemQuantity,
    saleGold: saleGold,
    otherGold: otherGold,
  );
  final SeasonExplorationStats exploration = SeasonExplorationStats(
    fishAttemptCount: fishAttemptCount,
    fishSuccessCount: fishSuccessCount,
    fishCaughtQuantity: fishCaughtQuantity,
    forageCount: forageCount,
    museumDonationCount: museumDonationCount,
    digCount: digCount,
    trashSearchCount: trashSearchCount,
  );
  final SeasonGrowthStats growth = SeasonGrowthStats(
    skillUpCount: skillUpCount,
    questCompletedCount: questCompletedCount,
    questFailedCount: questFailedCount,
    milestoneCount: milestoneCount,
  );
  final SeasonLeisureStats leisure = SeasonLeisureStats(
    outfitChangeCount: outfitChangeCount,
    tvWatchedCount: tvWatchedCount,
    homeDecorationCount: homeDecorationCount,
    calendarViewedCount: calendarViewedCount,
  );

  final List<SeasonNpcStanding> growthStandings =
      npcNetChanges.entries
          .where((MapEntry<String, int> entry) => entry.value > 0)
          .map(
            (MapEntry<String, int> entry) => SeasonNpcStanding(
              npcId: npcIds[entry.key],
              npcName: npcDisplayNameFor(entry.key),
              netChange: entry.value,
            ),
          )
          .toList()
        ..sort((SeasonNpcStanding a, SeasonNpcStanding b) {
          final int byChange = b.netChange.compareTo(a.netChange);
          return byChange != 0 ? byChange : a.npcName.compareTo(b.npcName);
        });
  final List<SeasonNpcStanding> declineStandings =
      npcNetChanges.entries
          .where((MapEntry<String, int> entry) => entry.value < 0)
          .map(
            (MapEntry<String, int> entry) => SeasonNpcStanding(
              npcId: npcIds[entry.key],
              npcName: npcDisplayNameFor(entry.key),
              netChange: entry.value,
            ),
          )
          .toList()
        ..sort((SeasonNpcStanding a, SeasonNpcStanding b) {
          final int byChange = a.netChange.compareTo(b.netChange);
          return byChange != 0 ? byChange : a.npcName.compareTo(b.npcName);
        });

  final SeasonNpcReview npcReview = SeasonNpcReview(
    interactedNpcNames: Set.unmodifiable(interactedNpcNames),
    topGrowth: List.unmodifiable(growthStandings.take(maxSeasonNpcRankings)),
    declines: List.unmodifiable(declineStandings.take(maxSeasonNpcRankings)),
  );

  final Map<SeasonLifeDomain, int> domainCounts = <SeasonLifeDomain, int>{
    SeasonLifeDomain.farming: farming.activityCount,
    SeasonLifeDomain.mining: mining.activityCount,
    SeasonLifeDomain.social: social.activityCount,
    SeasonLifeDomain.economy: economy.activityCount,
    SeasonLifeDomain.exploration: exploration.activityCount,
    SeasonLifeDomain.growth: growth.activityCount,
    SeasonLifeDomain.leisure: leisure.activityCount,
  };
  final List<MapEntry<SeasonLifeDomain, int>> rankedEntries =
      domainCounts.entries
          .where((MapEntry<SeasonLifeDomain, int> entry) => entry.value > 0)
          .toList()
        ..sort((
          MapEntry<SeasonLifeDomain, int> a,
          MapEntry<SeasonLifeDomain, int> b,
        ) {
          final int byCount = b.value.compareTo(a.value);
          return byCount != 0 ? byCount : a.key.index.compareTo(b.key.index);
        });
  final List<SeasonLifeDomain> rankedDomains = rankedEntries
      .map((MapEntry<SeasonLifeDomain, int> entry) => entry.key)
      .toList(growable: false);

  SeasonLifeDomain? primaryDomain;
  SeasonLifeDomain? secondaryDomain;
  if (rankedEntries.isNotEmpty) {
    primaryDomain = rankedEntries.first.key;
    if (rankedEntries.length > 1) {
      final int primaryCount = rankedEntries.first.value;
      final int secondaryCount = rankedEntries[1].value;
      if (secondaryCount >= _minSecondaryDomainCount &&
          secondaryCount * 100 >= primaryCount * _secondaryDomainRatioPercent) {
        secondaryDomain = rankedEntries[1].key;
      }
    }
  }

  return SeasonStatsResult(
    farming: farming,
    mining: mining,
    social: social,
    economy: economy,
    exploration: exploration,
    growth: growth,
    leisure: leisure,
    npcReview: npcReview,
    rankedDomains: List.unmodifiable(rankedDomains),
    primaryDomain: primaryDomain,
    secondaryDomain: secondaryDomain,
  );
}
