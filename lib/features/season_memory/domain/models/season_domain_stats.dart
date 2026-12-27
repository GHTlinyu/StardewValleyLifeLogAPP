/// 季节回忆的生活领域。
enum SeasonLifeDomain {
  farming,
  mining,
  social,
  economy,
  exploration,
  growth,
  leisure,
}

/// 农场经营领域统计。
class SeasonFarmingStats {
  const SeasonFarmingStats({
    this.cropPlantingCount = 0,
    this.grassPlantingCount = 0,
    this.treePlantingCount = 0,
    this.wateringCount = 0,
    this.fertilizingCount = 0,
    this.tillageCount = 0,
    this.harvestCount = 0,
    this.harvestItemQuantity = 0,
    this.treeChoppedCount = 0,
    this.animalPettedCount = 0,
    this.animalProduceCount = 0,
    this.artisanGoodsCount = 0,
    this.craftedCount = 0,
    this.cookedCount = 0,
  });

  final int cropPlantingCount;
  final int grassPlantingCount;
  final int treePlantingCount;
  final int wateringCount;
  final int fertilizingCount;
  final int tillageCount;
  final int harvestCount;
  final int harvestItemQuantity;
  final int treeChoppedCount;
  final int animalPettedCount;
  final int animalProduceCount;
  final int artisanGoodsCount;
  final int craftedCount;
  final int cookedCount;

  int get plantingCount => cropPlantingCount + grassPlantingCount;

  int get treeActivityCount => treePlantingCount + treeChoppedCount;

  int get animalActivityCount => animalPettedCount + animalProduceCount;

  int get fieldCareCount => tillageCount + wateringCount + fertilizingCount;

  int get handmadeCount => artisanGoodsCount + craftedCount + cookedCount;

  int get activityCount =>
      plantingCount +
      treeActivityCount +
      wateringCount +
      fertilizingCount +
      tillageCount +
      harvestCount +
      animalActivityCount +
      artisanGoodsCount +
      craftedCount +
      cookedCount;
}

/// 矿洞探险领域统计。
class SeasonMiningStats {
  const SeasonMiningStats({
    this.oreMinedCount = 0,
    this.monsterDefeatedCount = 0,
    this.bombCount = 0,
    this.faintedCount = 0,
    this.deepestMineFloor,
  });

  final int oreMinedCount;
  final int monsterDefeatedCount;
  final int bombCount;
  final int faintedCount;

  /// 当季记录的矿洞最深楼层（来自怪物击败 / 玩家晕倒详情）。
  final int? deepestMineFloor;

  int get activityCount => oreMinedCount + monsterDefeatedCount + bombCount;
}

/// 社交生活领域统计。
class SeasonSocialStats {
  const SeasonSocialStats({
    this.dialogueCount = 0,
    this.giftCount = 0,
    this.heartEventCount = 0,
    this.phoneCallCount = 0,
    this.friendshipGainTotal = 0,
    this.friendshipLossTotal = 0,
  });

  final int dialogueCount;
  final int giftCount;

  /// 当季 NPC 红心事件次数（按底层事件计，不按 NPC 条数重复计）。
  final int heartEventCount;

  /// 当季通话次数（外拨与来电）。
  final int phoneCallCount;

  /// 正向好感度变化合计（点数）。
  final int friendshipGainTotal;

  /// 负向好感度变化绝对值合计（点数）。
  final int friendshipLossTotal;

  int get friendshipNetChange => friendshipGainTotal - friendshipLossTotal;

  int get activityCount =>
      dialogueCount + giftCount + heartEventCount + phoneCallCount;
}

/// 经济生活领域统计。
class SeasonEconomyStats {
  const SeasonEconomyStats({
    this.purchaseCount = 0,
    this.purchasedItemQuantity = 0,
    this.spentGold = 0,
    this.saleCount = 0,
    this.soldItemQuantity = 0,
    this.saleGold = 0,
    this.otherGold = 0,
  });

  final int purchaseCount;
  final int purchasedItemQuantity;
  final int spentGold;
  final int saleCount;
  final int soldItemQuantity;
  final int saleGold;

  /// 其他金币收入（已完成任务的金币奖励）。
  final int otherGold;

  int get totalIncome => saleGold + otherGold;

  int get netGold => totalIncome - spentGold;

  int get activityCount => purchaseCount + saleCount;
}

/// 收集探索领域统计。
class SeasonExplorationStats {
  const SeasonExplorationStats({
    this.fishAttemptCount = 0,
    this.fishSuccessCount = 0,
    this.fishCaughtQuantity = 0,
    this.forageCount = 0,
    this.museumDonationCount = 0,
    this.digCount = 0,
    this.trashSearchCount = 0,
  });

  final int fishAttemptCount;
  final int fishSuccessCount;
  final int fishCaughtQuantity;
  final int forageCount;
  final int museumDonationCount;

  /// 非翻耕的锄头挖掘次数。
  final int digCount;
  final int trashSearchCount;

  int get activityCount =>
      fishAttemptCount +
      forageCount +
      museumDonationCount +
      digCount +
      trashSearchCount;
}

/// 成长进步领域统计。
class SeasonGrowthStats {
  const SeasonGrowthStats({
    this.skillUpCount = 0,
    this.questCompletedCount = 0,
    this.questFailedCount = 0,
    this.milestoneCount = 0,
  });

  final int skillUpCount;
  final int questCompletedCount;
  final int questFailedCount;
  final int milestoneCount;

  int get activityCount => skillUpCount + questCompletedCount + milestoneCount;
}

/// 休闲生活领域统计。
class SeasonLeisureStats {
  const SeasonLeisureStats({
    this.outfitChangeCount = 0,
    this.tvWatchedCount = 0,
    this.homeDecorationCount = 0,
    this.calendarViewedCount = 0,
  });

  final int outfitChangeCount;
  final int tvWatchedCount;
  final int homeDecorationCount;
  final int calendarViewedCount;

  int get activityCount =>
      outfitChangeCount +
      tvWatchedCount +
      homeDecorationCount +
      calendarViewedCount;
}
