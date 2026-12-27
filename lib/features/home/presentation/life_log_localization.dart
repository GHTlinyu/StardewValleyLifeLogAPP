import 'package:stardew_valley_life_log_app/features/home/domain/errors/life_log_exception.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 事件类型显示名；未知类型/枚举值原样返回英文标识作为兜底。
String lifeLogEventTypeLabel(AppLocalizations l10n, String eventType) {
  return switch (eventType) {
    'npc_dialogue' => l10n.eventTypeNpcDialogue,
    'hoe_digging' => l10n.eventTypeHoeDigging,
    'item_purchased' => l10n.eventTypeItemPurchased,
    'item_sold' => l10n.eventTypeItemSold,
    'trash_can_search' => l10n.eventTypeTrashCanSearch,
    'crop_planting' => l10n.eventTypeCropPlanting,
    'crop_watering' => l10n.eventTypeCropWatering,
    'crop_fertilizing' => l10n.eventTypeCropFertilizing,
    'tree_planting' => l10n.eventTypeTreePlanting,
    'grass_planting' => l10n.eventTypeGrassPlanting,
    'crop_harvest' => l10n.eventTypeCropHarvest,
    'fish_caught' => l10n.eventTypeFishCaught,
    'forage_collected' => l10n.eventTypeForageCollected,
    'tree_chopped' => l10n.eventTypeTreeChopped,
    'ore_mined' => l10n.eventTypeOreMined,
    'museum_donation_event' => l10n.eventTypeMuseumDonation,
    'quest_event' => l10n.eventTypeQuest,
    'item_crafted' => l10n.eventTypeItemCrafted,
    'item_cooked' => l10n.eventTypeItemCooked,
    'monster_defeated' => l10n.eventTypeMonsterDefeated,
    'player_fainted' => l10n.eventTypePlayerFainted,
    'milestone_event' => l10n.eventTypeMilestone,
    'artisan_goods_harvest' => l10n.eventTypeArtisanGoodsHarvest,
    'animal_petted' => l10n.eventTypeAnimalPetted,
    'animal_produce_collected' => l10n.eventTypeAnimalProduceCollected,
    'skill_level_up' => l10n.eventTypeSkillLevelUp,
    'bomb_exploded' => l10n.eventTypeBombExploded,
    'npc_gift' => l10n.eventTypeNpcGift,
    'npc_friendship_changed' => l10n.eventTypeNpcFriendshipChanged,
    _ => eventType,
  };
}

/// 行为分类显示名；未知值原样返回英文标识作为兜底。
String lifeLogCategoryLabel(AppLocalizations l10n, String category) {
  return switch (category) {
    'social' => l10n.categorySocial,
    'tillage' => l10n.categoryTillage,
    'artifact_spot' => l10n.categoryArtifactSpot,
    'wild_digging' => l10n.categoryWildDigging,
    'empty_dig' => l10n.categoryEmptyDig,
    'economy' => l10n.categoryEconomy,
    'exploration' => l10n.categoryExploration,
    'farming' => l10n.categoryFarming,
    'foraging' => l10n.categoryForaging,
    'success' => l10n.categorySuccess,
    'escaped' => l10n.categoryEscaped,
    'failed' => l10n.categoryFailed,
    'tree' => l10n.categoryTree,
    'stump' => l10n.categoryStump,
    'sapling' => l10n.categorySapling,
    'fruit_tree' => l10n.categoryFruitTree,
    'log' => l10n.categoryLog,
    'moss' => l10n.categoryMoss,
    'twig' => l10n.categoryTwig,
    'stone' => l10n.categoryStone,
    'ore' => l10n.categoryOre,
    'coal' => l10n.categoryCoal,
    'gem' => l10n.categoryGem,
    'geode' => l10n.categoryGeode,
    'mystic' => l10n.categoryMystic,
    'boulder' => l10n.categoryBoulder,
    'donation' => l10n.categoryDonation,
    'main' => l10n.categoryMain,
    'daily' => l10n.categoryDaily,
    'special_order' => l10n.categorySpecialOrder,
    'backpack' => l10n.categoryBackpack,
    'workbench' => l10n.categoryWorkbench,
    'kitchen' => l10n.categoryKitchen,
    'cookout_kit' => l10n.categoryCookoutKit,
    'cave' => l10n.categoryCave,
    'dungeon' => l10n.categoryDungeon,
    'other' => l10n.categoryOther,
    'exhausted' => l10n.categoryExhausted,
    'late_night' => l10n.categoryLateNight,
    'knocked_out' => l10n.categoryKnockedOut,
    'community_center' => l10n.categoryCommunityCenter,
    'joja' => l10n.categoryJoja,
    'artisan_goods' => l10n.categoryArtisanGoods,
    'farm_animal' => l10n.categoryFarmAnimal,
    'cherry_bomb' => l10n.categoryCherryBomb,
    'bomb' => l10n.categoryBomb,
    'mega_bomb' => l10n.categoryMegaBomb,
    'fishing' => l10n.categoryFishing,
    'mining' => l10n.categoryMining,
    'combat' => l10n.categoryCombat,
    _ => category,
  };
}

String lifeLogQualityLabel(AppLocalizations l10n, int quality) {
  return switch (quality) {
    0 => l10n.qualityCommon,
    1 => l10n.qualitySilver,
    2 => l10n.qualityGold,
    4 => l10n.qualityIridium,
    _ => quality.toString(),
  };
}

String lifeLogBoolLabel(AppLocalizations l10n, bool value) {
  return value ? l10n.commonYes : l10n.commonNo;
}

String lifeLogWeatherLabel(AppLocalizations l10n, String weather) {
  return switch (weather) {
    'sunny' => l10n.weatherSunny,
    'rainy' => l10n.weatherRainy,
    'stormy' => l10n.weatherStormy,
    'snowy' => l10n.weatherSnowy,
    'windy' => l10n.weatherWindy,
    'green_rain' => l10n.weatherGreenRain,
    _ => weather,
  };
}

String lifeLogHarvestTypeLabel(AppLocalizations l10n, String type) {
  return switch (type) {
    'crop' => l10n.harvestTypeCrop,
    'fruit' => l10n.harvestTypeFruit,
    'mushroom' => l10n.harvestTypeMushroom,
    'hay' => l10n.harvestTypeHay,
    'fiber' => l10n.harvestTypeFiber,
    _ => type,
  };
}

String lifeLogChannelLabel(AppLocalizations l10n, String channel) {
  return switch (channel) {
    'shop' => l10n.channelShop,
    'shipping_bin' => l10n.channelShippingBin,
    _ => channel,
  };
}

String lifeLogQuestStatusLabel(AppLocalizations l10n, String status) {
  return switch (status) {
    'completed' => l10n.questStatusCompleted,
    'failed' => l10n.questStatusFailed,
    _ => status,
  };
}

String lifeLogReactionLabel(AppLocalizations l10n, String reaction) {
  return switch (reaction) {
    'love' => l10n.reactionLove,
    'like' => l10n.reactionLike,
    'neutral' => l10n.reactionNeutral,
    'dislike' => l10n.reactionDislike,
    'hate' => l10n.reactionHate,
    'special' => l10n.reactionSpecial,
    _ => reaction,
  };
}

String lifeLogRewardTypeLabel(AppLocalizations l10n, String rewardType) {
  return switch (rewardType) {
    'money' => l10n.rewardTypeMoney,
    'item' => l10n.rewardTypeItem,
    'friendship' => l10n.rewardTypeFriendship,
    'gems' => l10n.rewardTypeGems,
    'mail' => l10n.rewardTypeMail,
    'reset_event' => l10n.rewardTypeResetEvent,
    'unlock' => l10n.rewardTypeUnlock,
    _ => rewardType,
  };
}

String lifeLogTargetTypeLabel(AppLocalizations l10n, String targetType) {
  return switch (targetType) {
    'object' => l10n.targetTypeObject,
    'crop' => l10n.targetTypeCrop,
    'tree' => l10n.targetTypeTree,
    'fruit_tree' => l10n.targetTypeFruitTree,
    'grass' => l10n.targetTypeGrass,
    'monster' => l10n.targetTypeMonster,
    _ => targetType,
  };
}

String lifeLogChangeReasonLabel(AppLocalizations l10n, String reason) {
  return switch (reason) {
    'talk' => l10n.changeReasonTalk,
    'gift' => l10n.changeReasonGift,
    'bouquet' => l10n.changeReasonBouquet,
    'engagement' => l10n.changeReasonEngagement,
    'proposal_rejected' => l10n.changeReasonProposalRejected,
    'kiss' => l10n.changeReasonKiss,
    'quest' => l10n.changeReasonQuest,
    'special_order' => l10n.changeReasonSpecialOrder,
    'event' => l10n.changeReasonEvent,
    'festival' => l10n.changeReasonFestival,
    'trash_can' => l10n.changeReasonTrashCan,
    'slingshot' => l10n.changeReasonSlingshot,
    'spouse_jealousy' => l10n.changeReasonSpouseJealousy,
    'spouse_monster' => l10n.changeReasonSpouseMonster,
    'mail' => l10n.changeReasonMail,
    'trigger_action' => l10n.changeReasonTriggerAction,
    'daily_decay' => l10n.changeReasonDailyDecay,
    'weekly_gift_bonus' => l10n.changeReasonWeeklyGiftBonus,
    'breakup' => l10n.changeReasonBreakup,
    'divorce' => l10n.changeReasonDivorce,
    'house_upgrade' => l10n.changeReasonHouseUpgrade,
    'other' => l10n.changeReasonOther,
    _ => reason,
  };
}

String lifeLogErrorMessage(AppLocalizations l10n, Object? error) {
  if (error is LifeLogException) {
    return switch (error.code) {
      LifeLogErrorCode.fileNotFound => l10n.lifeLogErrorFileNotFound,
      LifeLogErrorCode.invalidFile => l10n.lifeLogErrorInvalidFile,
      LifeLogErrorCode.incompatibleSchema =>
        l10n.lifeLogErrorIncompatibleSchema,
      LifeLogErrorCode.importFailed => l10n.lifeLogErrorImportFailed,
      LifeLogErrorCode.readFailed => l10n.lifeLogErrorReadFailed,
    };
  }
  return l10n.lifeLogErrorReadFailed;
}
