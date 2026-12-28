/// 季节回忆事件详情：只保留季节统计、亮点识别与 NPC 关系回顾需要的字段。
sealed class SeasonEventDetails {
  const SeasonEventDetails();
}

/// NPC 对话 / 送礼详情。
class SeasonNpcDetails extends SeasonEventDetails {
  const SeasonNpcDetails({required this.npcName});

  final String npcName;
}

/// NPC 好感度变化详情。
class SeasonFriendshipDetails extends SeasonEventDetails {
  const SeasonFriendshipDetails({
    required this.npcId,
    required this.npcName,
    required this.friendshipChange,
  });

  final String npcId;
  final String npcName;
  final int friendshipChange;
}

/// 物品购买 / 出售详情。
class SeasonItemFlowDetails extends SeasonEventDetails {
  const SeasonItemFlowDetails({
    required this.itemName,
    required this.quantity,
    required this.totalPrice,
  });

  final String itemName;
  final int quantity;
  final int totalPrice;
}

/// 农作物收获详情。
class SeasonCropHarvestDetails extends SeasonEventDetails {
  const SeasonCropHarvestDetails({
    required this.itemName,
    required this.quantity,
  });

  final String itemName;
  final int quantity;
}

/// NPC 红心事件中的单个 NPC 信息。
class SeasonHeartEventNpc {
  const SeasonHeartEventNpc({required this.npcName, required this.heartLevel});

  final String npcName;
  final int heartLevel;
}

/// NPC 红心事件详情（1:N，多 NPC 事件合并为一个详情对象）。
class SeasonHeartEventDetails extends SeasonEventDetails {
  const SeasonHeartEventDetails({required this.npcs});

  final List<SeasonHeartEventNpc> npcs;
}

/// 钓鱼成功详情。
class SeasonFishDetails extends SeasonEventDetails {
  const SeasonFishDetails({required this.itemName, required this.quantity});

  final String? itemName;
  final int quantity;
}

/// 博物馆捐赠详情。
class SeasonMuseumDetails extends SeasonEventDetails {
  const SeasonMuseumDetails({required this.itemName});

  final String itemName;
}

/// 任务事件详情（含已完成任务的金币奖励合计）。
class SeasonQuestDetails extends SeasonEventDetails {
  const SeasonQuestDetails({
    required this.questId,
    required this.questName,
    required this.status,
    required this.moneyReward,
  });

  final String questId;
  final String questName;
  final String status;
  final int moneyReward;
}

/// 技能升级详情。
class SeasonSkillDetails extends SeasonEventDetails {
  const SeasonSkillDetails({
    required this.skillName,
    required this.levelAfter,
    required this.professionName,
  });

  final String skillName;
  final int levelAfter;
  final String? professionName;
}

/// 里程碑事件详情。
class SeasonMilestoneDetails extends SeasonEventDetails {
  const SeasonMilestoneDetails({
    required this.bundleName,
    required this.areaName,
    required this.projectName,
  });

  final String? bundleName;
  final String? areaName;
  final String? projectName;
}

/// 怪物击败详情（洞穴层数）。
class SeasonMonsterDetails extends SeasonEventDetails {
  const SeasonMonsterDetails({required this.floorLevel});

  final int? floorLevel;
}

/// 玩家晕倒 / 击倒详情（洞穴层数）。
class SeasonFaintedDetails extends SeasonEventDetails {
  const SeasonFaintedDetails({required this.floorLevel});

  final int? floorLevel;
}
