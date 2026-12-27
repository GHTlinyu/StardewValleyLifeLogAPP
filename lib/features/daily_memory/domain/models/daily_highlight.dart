import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event_details.dart';

/// 当天值得纪念的重要时刻（结构化数据，由文案层渲染为文本）。
sealed class DailyHighlight {
  const DailyHighlight();
}

/// 社区中心 / Joja 里程碑。
class MilestoneHighlight extends DailyHighlight {
  const MilestoneHighlight({
    required this.bundleName,
    required this.areaName,
    required this.projectName,
  });

  final String? bundleName;
  final String? areaName;
  final String? projectName;
}

/// 技能升级。
class SkillLevelUpHighlight extends DailyHighlight {
  const SkillLevelUpHighlight({
    required this.skillName,
    required this.levelAfter,
    required this.professionName,
  });

  final String? skillName;
  final int? levelAfter;
  final String? professionName;
}

/// 任务完成。
class QuestCompletedHighlight extends DailyHighlight {
  const QuestCompletedHighlight({
    required this.questName,
    required this.isSpecialOrder,
  });

  final String? questName;
  final bool isSpecialOrder;
}

/// 博物馆捐赠。
class MuseumDonationHighlight extends DailyHighlight {
  const MuseumDonationHighlight({required this.itemName});

  final String? itemName;
}

/// 完美钓鱼。
class PerfectFishHighlight extends DailyHighlight {
  const PerfectFishHighlight({required this.itemName});

  final String? itemName;
}

/// NPC 好感度提升到新的心级。
class FriendshipHeartHighlight extends DailyHighlight {
  const FriendshipHeartHighlight({
    required this.npcName,
    required this.heartsAfter,
  });

  final String npcName;
  final int heartsAfter;
}

/// NPC 红心事件（多 NPC 合并为一条；仅包含心级 >= 1 的 NPC）。
class HeartEventHighlight extends DailyHighlight {
  const HeartEventHighlight({required this.npcs});

  final List<NpcHeartEventNpc> npcs;
}

/// 玩家晕倒/击倒。
class FaintedHighlight extends DailyHighlight {
  const FaintedHighlight({
    required this.category,
    required this.monsterName,
    required this.floorLevel,
  });

  final String category;
  final String? monsterName;
  final int? floorLevel;
}
