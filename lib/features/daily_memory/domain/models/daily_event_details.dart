/// 物品堆叠信息（掉落物、奖励物品、宝箱物品等）。
class ItemStack {
  const ItemStack({
    required this.itemId,
    required this.itemName,
    required this.quantity,
  });

  final String itemId;
  final String itemName;
  final int quantity;
}

/// 任务奖励信息。
class QuestReward {
  const QuestReward({required this.type, this.name, required this.quantity});

  final String type;
  final String? name;
  final int quantity;
}

/// 事件详情：由仓库层从各事件详情/子表读取，只保留每日记忆规则需要的字段。
sealed class DailyEventDetails {
  const DailyEventDetails();
}

/// NPC 对话详情。
class NpcDialogueDetails extends DailyEventDetails {
  const NpcDialogueDetails({required this.npcName});

  final String npcName;
}

/// NPC 送礼详情。
class NpcGiftDetails extends DailyEventDetails {
  const NpcGiftDetails({
    required this.npcName,
    required this.itemName,
    required this.reaction,
  });

  final String npcName;
  final String itemName;
  final String reaction;
}

/// NPC 好感度变化详情。
class NpcFriendshipDetails extends DailyEventDetails {
  const NpcFriendshipDetails({
    required this.npcName,
    required this.friendshipBefore,
    required this.friendshipAfter,
    required this.friendshipChange,
    required this.changeReason,
  });

  final String npcName;
  final int friendshipBefore;
  final int friendshipAfter;
  final int friendshipChange;
  final String changeReason;
}

/// 物品购买/出售详情。
class ItemFlowDetails extends DailyEventDetails {
  const ItemFlowDetails({
    required this.itemName,
    required this.quantity,
    required this.totalPrice,
    this.shopName,
  });

  final String itemName;
  final int quantity;
  final int totalPrice;
  final String? shopName;
}

/// 翻垃圾桶详情。
class TrashSearchDetails extends DailyEventDetails {
  const TrashSearchDetails({
    required this.itemName,
    required this.quantity,
    required this.isMegaSuccess,
  });

  final String? itemName;
  final int quantity;
  final bool isMegaSuccess;
}

/// 单个物品产出详情（农作物收获、采集、制作、烹饪、家畜产物、手工制品等）。
class ItemQuantityDetails extends DailyEventDetails {
  const ItemQuantityDetails({required this.itemName, required this.quantity});

  final String itemName;
  final int quantity;
}

/// 钓鱼详情（含宝箱物品）。
class FishCaughtDetails extends DailyEventDetails {
  const FishCaughtDetails({
    required this.itemName,
    required this.quantity,
    required this.isPerfect,
    required this.hasTreasure,
    required this.treasures,
  });

  final String? itemName;
  final int quantity;
  final bool isPerfect;
  final bool hasTreasure;
  final List<ItemStack> treasures;
}

/// 掉落物详情（锄头挖掘、伐木、炸弹爆炸等）。
class DropsDetails extends DailyEventDetails {
  const DropsDetails({required this.drops});

  final List<ItemStack> drops;
}

/// 博物馆捐赠详情（含奖励物品）。
class MuseumDonationDetails extends DailyEventDetails {
  const MuseumDonationDetails({required this.itemName, required this.rewards});

  final String itemName;
  final List<ItemStack> rewards;
}

/// 任务事件详情。
class QuestDetails extends DailyEventDetails {
  const QuestDetails({
    required this.questId,
    required this.questName,
    required this.status,
    required this.rewards,
  });

  final String questId;
  final String questName;
  final String status;
  final List<QuestReward> rewards;
}

/// 技能升级详情。
class SkillLevelUpDetails extends DailyEventDetails {
  const SkillLevelUpDetails({
    required this.skillName,
    required this.levelAfter,
    required this.professionName,
  });

  final String skillName;
  final int levelAfter;
  final String? professionName;
}

/// 玩家晕倒/击倒详情。
class PlayerFaintedDetails extends DailyEventDetails {
  const PlayerFaintedDetails({
    required this.monsterName,
    required this.floorLevel,
  });

  final String? monsterName;
  final int? floorLevel;
}

/// 里程碑事件详情（含物品奖励）。
class MilestoneDetails extends DailyEventDetails {
  const MilestoneDetails({
    required this.bundleName,
    required this.areaName,
    required this.projectName,
    required this.itemRewards,
  });

  final String? bundleName;
  final String? areaName;
  final String? projectName;
  final List<ItemStack> itemRewards;
}

/// NPC 红心事件中的单个 NPC 信息。
class NpcHeartEventNpc {
  const NpcHeartEventNpc({required this.npcName, required this.heartLevel});

  final String npcName;
  final int heartLevel;
}

/// NPC 红心事件详情（1:N，多 NPC 事件合并为一个详情对象）。
class NpcHeartEventDetails extends DailyEventDetails {
  const NpcHeartEventDetails({required this.npcs});

  final List<NpcHeartEventNpc> npcs;
}

/// 看电视详情。
class TvWatchedDetails extends DailyEventDetails {
  const TvWatchedDetails({required this.programId, required this.programName});

  final String programId;
  final String programName;
}

/// 布置家居详情。
class HomeDecorationDetails extends DailyEventDetails {
  const HomeDecorationDetails({required this.itemName});

  final String itemName;
}

/// 通电话详情。
class PhoneCallDetails extends DailyEventDetails {
  const PhoneCallDetails({
    required this.npcName,
    required this.actionId,
    required this.actionName,
  });

  final String? npcName;
  final String actionId;
  final String actionName;
}
