/// 事件详情公共基类；各事件类型对应一个子类。
sealed class LifeLogEventDetail {
  const LifeLogEventDetail();
}

/// 物品条目（掉落物、宝箱物品、损失物品等通用结构）。
class LifeLogItemEntry {
  const LifeLogItemEntry({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    this.quality,
  });

  final String itemId;
  final String itemName;
  final int quantity;
  final int? quality;
}

/// 博物馆捐赠奖励条目。
class LifeLogMuseumReward {
  const LifeLogMuseumReward({
    required this.rewardId,
    this.rewardItemId,
    this.rewardItemName,
    required this.quantity,
  });

  final String rewardId;
  final String? rewardItemId;
  final String? rewardItemName;
  final int quantity;
}

/// 任务奖励条目。
class LifeLogQuestReward {
  const LifeLogQuestReward({
    required this.rewardType,
    this.rewardId,
    this.rewardName,
    required this.quantity,
  });

  final String rewardType;
  final String? rewardId;
  final String? rewardName;
  final int quantity;
}

/// 里程碑奖励条目。
class LifeLogMilestoneReward {
  const LifeLogMilestoneReward({
    required this.rewardType,
    required this.rewardId,
    required this.rewardName,
    required this.quantity,
    required this.quality,
  });

  final String rewardType;
  final String rewardId;
  final String rewardName;
  final int quantity;
  final int quality;
}

/// 炸弹摧毁物条目。
class LifeLogDestroyedObject {
  const LifeLogDestroyedObject({
    required this.targetType,
    required this.targetId,
    required this.targetName,
    required this.quantity,
  });

  final String targetType;
  final String targetId;
  final String targetName;
  final int quantity;
}

/// `npc_dialogue`：NPC 对话。
final class NpcDialogueEventDetail extends LifeLogEventDetail {
  const NpcDialogueEventDetail({
    required this.npcName,
    required this.npcDisplayName,
    required this.dialogueText,
  });

  final String npcName;
  final String npcDisplayName;
  final String dialogueText;
}

/// `hoe_digging`：锄头挖掘。
final class HoeDiggingEventDetail extends LifeLogEventDetail {
  const HoeDiggingEventDetail({
    required this.hoeLevel,
    required this.staminaCost,
    required this.isCharged,
    required this.drops,
  });

  final int hoeLevel;
  final double staminaCost;
  final bool isCharged;
  final List<LifeLogItemEntry> drops;
}

/// `item_purchased`：物品购买。
final class ItemPurchasedEventDetail extends LifeLogEventDetail {
  const ItemPurchasedEventDetail({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
    required this.unitPrice,
    required this.totalPrice,
    required this.shopId,
    required this.shopName,
  });

  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  final int unitPrice;
  final int totalPrice;
  final String shopId;
  final String shopName;
}

/// `item_sold`：物品出售。
final class ItemSoldEventDetail extends LifeLogEventDetail {
  const ItemSoldEventDetail({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
    required this.unitPrice,
    required this.totalPrice,
    required this.channel,
    this.shopId,
    this.shopName,
  });

  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  final int unitPrice;
  final int totalPrice;
  final String channel;
  final String? shopId;
  final String? shopName;
}

/// `trash_can_search`：翻垃圾桶。
final class TrashCanSearchEventDetail extends LifeLogEventDetail {
  const TrashCanSearchEventDetail({
    required this.trashCanId,
    this.itemId,
    this.itemName,
    required this.quantity,
    required this.quality,
    required this.isMegaSuccess,
    required this.isDoubleMegaSuccess,
    this.witnessNpcId,
    this.witnessNpcName,
    this.friendshipChange,
  });

  final String trashCanId;
  final String? itemId;
  final String? itemName;
  final int quantity;
  final int quality;
  final bool isMegaSuccess;
  final bool isDoubleMegaSuccess;
  final String? witnessNpcId;
  final String? witnessNpcName;
  final int? friendshipChange;
}

/// `crop_planting`：农作物种植。
final class CropPlantingEventDetail extends LifeLogEventDetail {
  const CropPlantingEventDetail({
    required this.seedId,
    required this.seedName,
    required this.isGardenPot,
  });

  final String seedId;
  final String seedName;
  final bool isGardenPot;
}

/// `crop_watering`：农作物浇水。
final class CropWateringEventDetail extends LifeLogEventDetail {
  const CropWateringEventDetail({
    this.cropItemId,
    this.cropItemName,
    required this.canLevel,
    required this.isCharged,
    required this.staminaCost,
    required this.isGardenPot,
  });

  final String? cropItemId;
  final String? cropItemName;
  final int canLevel;
  final bool isCharged;
  final double staminaCost;
  final bool isGardenPot;
}

/// `crop_fertilizing`：农作物施肥。
final class CropFertilizingEventDetail extends LifeLogEventDetail {
  const CropFertilizingEventDetail({
    required this.fertilizerId,
    required this.fertilizerName,
    this.cropItemId,
    this.cropItemName,
    required this.isGardenPot,
  });

  final String fertilizerId;
  final String fertilizerName;
  final String? cropItemId;
  final String? cropItemName;
  final bool isGardenPot;
}

/// `tree_planting`：树苗种植。
final class TreePlantingEventDetail extends LifeLogEventDetail {
  const TreePlantingEventDetail({
    required this.itemId,
    required this.itemName,
    required this.isGardenPot,
  });

  final String itemId;
  final String itemName;
  final bool isGardenPot;
}

/// `grass_planting`：草籽种植。
final class GrassPlantingEventDetail extends LifeLogEventDetail {
  const GrassPlantingEventDetail({
    required this.itemId,
    required this.itemName,
  });

  final String itemId;
  final String itemName;
}

/// `crop_harvest`：农作物收获。
final class CropHarvestEventDetail extends LifeLogEventDetail {
  const CropHarvestEventDetail({
    required this.harvestType,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });

  final String harvestType;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
}

/// `fish_caught`：钓鱼。
final class FishCaughtEventDetail extends LifeLogEventDetail {
  const FishCaughtEventDetail({
    this.itemId,
    this.itemName,
    required this.quantity,
    required this.quality,
    this.fishSize,
    required this.isPerfect,
    required this.hasTreasure,
    this.durationSeconds,
    required this.treasures,
  });

  final String? itemId;
  final String? itemName;
  final int quantity;
  final int quality;
  final int? fishSize;
  final bool isPerfect;
  final bool hasTreasure;
  final double? durationSeconds;
  final List<LifeLogItemEntry> treasures;
}

/// `forage_collected`：采集。
final class ForageCollectedEventDetail extends LifeLogEventDetail {
  const ForageCollectedEventDetail({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });

  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
}

/// `tree_chopped`：伐木。
final class TreeChoppedEventDetail extends LifeLogEventDetail {
  const TreeChoppedEventDetail({required this.treeType, required this.drops});

  final String treeType;
  final List<LifeLogItemEntry> drops;
}

/// `ore_mined`：挖矿。
final class OreMinedEventDetail extends LifeLogEventDetail {
  const OreMinedEventDetail({
    required this.stoneId,
    required this.stoneType,
    required this.pickaxeLevel,
    required this.drops,
  });

  final String stoneId;
  final String stoneType;
  final int pickaxeLevel;
  final List<LifeLogItemEntry> drops;
}

/// `museum_donation_event`：博物馆捐赠。
final class MuseumDonationEventDetail extends LifeLogEventDetail {
  const MuseumDonationEventDetail({
    required this.itemId,
    required this.itemName,
    required this.rewards,
  });

  final String itemId;
  final String itemName;
  final List<LifeLogMuseumReward> rewards;
}

/// `quest_event`：任务事件。
final class QuestEventDetail extends LifeLogEventDetail {
  const QuestEventDetail({
    required this.questId,
    required this.questName,
    required this.questDescription,
    required this.currentObjective,
    this.npcId,
    this.npcName,
    required this.status,
    required this.rewards,
  });

  final String questId;
  final String questName;
  final String questDescription;
  final String currentObjective;
  final String? npcId;
  final String? npcName;
  final String status;
  final List<LifeLogQuestReward> rewards;
}

/// `item_crafted`：手工制作。
final class ItemCraftedEventDetail extends LifeLogEventDetail {
  const ItemCraftedEventDetail({
    required this.itemId,
    required this.itemName,
    required this.quantity,
  });

  final String itemId;
  final String itemName;
  final int quantity;
}

/// `item_cooked`：烹饪。
final class ItemCookedEventDetail extends LifeLogEventDetail {
  const ItemCookedEventDetail({
    required this.itemId,
    required this.itemName,
    required this.quantity,
  });

  final String itemId;
  final String itemName;
  final int quantity;
}

/// `monster_defeated`：怪物击败。
final class MonsterDefeatedEventDetail extends LifeLogEventDetail {
  const MonsterDefeatedEventDetail({
    required this.monsterId,
    required this.monsterName,
    this.floorLevel,
    this.weapon,
    this.weaponId,
    required this.weaponLevel,
    required this.drops,
  });

  final String monsterId;
  final String monsterName;
  final int? floorLevel;
  final String? weapon;
  final String? weaponId;
  final int weaponLevel;
  final List<LifeLogItemEntry> drops;
}

/// `player_fainted`：玩家晕倒/击倒。
final class PlayerFaintedEventDetail extends LifeLogEventDetail {
  const PlayerFaintedEventDetail({
    this.floorLevel,
    this.monsterId,
    this.monsterName,
    required this.stamina,
    required this.health,
    required this.lostItems,
  });

  final int? floorLevel;
  final String? monsterId;
  final String? monsterName;
  final double stamina;
  final int health;
  final List<LifeLogItemEntry> lostItems;
}

/// `milestone_event`：里程碑事件。
final class MilestoneEventDetail extends LifeLogEventDetail {
  const MilestoneEventDetail({
    this.bundleId,
    this.bundleName,
    this.areaId,
    this.areaName,
    this.projectId,
    this.projectName,
    required this.rewards,
  });

  final int? bundleId;
  final String? bundleName;
  final int? areaId;
  final String? areaName;
  final String? projectId;
  final String? projectName;
  final List<LifeLogMilestoneReward> rewards;
}

/// `artisan_goods_harvest`：手工制品收获。
final class ArtisanGoodsHarvestEventDetail extends LifeLogEventDetail {
  const ArtisanGoodsHarvestEventDetail({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
    required this.machineId,
    required this.machineName,
  });

  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  final String machineId;
  final String machineName;
}

/// `animal_petted`：家畜/宠物摸摸。
final class AnimalPettedEventDetail extends LifeLogEventDetail {
  const AnimalPettedEventDetail({
    required this.animalTypeId,
    required this.animalTypeName,
    required this.animalName,
    required this.animalUniqueId,
    required this.friendshipBefore,
    required this.friendshipAfter,
  });

  final String animalTypeId;
  final String animalTypeName;
  final String animalName;
  final String animalUniqueId;
  final int friendshipBefore;
  final int friendshipAfter;
}

/// `animal_produce_collected`：家畜产物收集。
final class AnimalProduceCollectedEventDetail extends LifeLogEventDetail {
  const AnimalProduceCollectedEventDetail({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
    this.animalTypeId,
    this.animalTypeName,
    this.animalName,
    this.animalUniqueId,
  });

  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  final String? animalTypeId;
  final String? animalTypeName;
  final String? animalName;
  final String? animalUniqueId;
}

/// `skill_level_up`：玩家技能升级。
final class SkillLevelUpEventDetail extends LifeLogEventDetail {
  const SkillLevelUpEventDetail({
    required this.skillId,
    required this.skillName,
    required this.levelBefore,
    required this.levelAfter,
    this.professionId,
    this.professionName,
  });

  final String skillId;
  final String skillName;
  final int levelBefore;
  final int levelAfter;
  final int? professionId;
  final String? professionName;
}

/// `bomb_exploded`：炸弹爆炸。
final class BombExplodedEventDetail extends LifeLogEventDetail {
  const BombExplodedEventDetail({
    required this.bombId,
    required this.bombName,
    required this.radius,
    required this.destroyedObjects,
    required this.drops,
  });

  final String bombId;
  final String bombName;
  final int radius;
  final List<LifeLogDestroyedObject> destroyedObjects;
  final List<LifeLogItemEntry> drops;
}

/// `npc_gift`：NPC 送礼。
final class NpcGiftEventDetail extends LifeLogEventDetail {
  const NpcGiftEventDetail({
    required this.npcId,
    required this.npcName,
    required this.itemId,
    required this.itemName,
    required this.quality,
    required this.reaction,
    this.responseText,
  });

  final String npcId;
  final String npcName;
  final String itemId;
  final String itemName;
  final int quality;
  final String reaction;
  final String? responseText;
}

/// `npc_friendship_changed`：NPC 好感度变化。
final class NpcFriendshipChangedEventDetail extends LifeLogEventDetail {
  const NpcFriendshipChangedEventDetail({
    required this.npcId,
    required this.npcName,
    required this.friendshipBefore,
    required this.friendshipAfter,
    required this.friendshipChange,
    required this.changeReason,
  });

  final String npcId;
  final String npcName;
  final int friendshipBefore;
  final int friendshipAfter;
  final int friendshipChange;
  final String changeReason;
}
