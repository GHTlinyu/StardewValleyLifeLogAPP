import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event_details.dart';

/// 季节重要时刻（结构化数据，由文案层渲染为文本）。
sealed class SeasonHighlight {
  const SeasonHighlight({required this.gameDay, required this.dayOfSeason});

  /// 事件发生的游戏日期原始文本。
  final String gameDay;

  /// 季节内第几天（1 ~ 28）。
  final int dayOfSeason;
}

/// 第一次收获农作物。
class FirstCropHarvestHighlight extends SeasonHighlight {
  const FirstCropHarvestHighlight({
    required super.gameDay,
    required super.dayOfSeason,
    required this.itemName,
  });

  final String? itemName;
}

/// 第一次进入矿洞。
class FirstMineVisitHighlight extends SeasonHighlight {
  const FirstMineVisitHighlight({
    required super.gameDay,
    required super.dayOfSeason,
  });
}

/// 第一次钓到鱼。
class FirstFishCatchHighlight extends SeasonHighlight {
  const FirstFishCatchHighlight({
    required super.gameDay,
    required super.dayOfSeason,
    required this.itemName,
  });

  final String? itemName;
}

/// 第一次向博物馆捐赠。
class FirstMuseumDonationHighlight extends SeasonHighlight {
  const FirstMuseumDonationHighlight({
    required super.gameDay,
    required super.dayOfSeason,
    required this.itemName,
  });

  final String? itemName;
}

/// 完成第一个任务。
class FirstQuestCompletedHighlight extends SeasonHighlight {
  const FirstQuestCompletedHighlight({
    required super.gameDay,
    required super.dayOfSeason,
  });
}

/// 第一次触发红心事件（心级 >= 1）。
class FirstHeartEventHighlight extends SeasonHighlight {
  const FirstHeartEventHighlight({
    required super.gameDay,
    required super.dayOfSeason,
    required this.npcs,
  });

  final List<SeasonHeartEventNpc> npcs;
}

/// NPC 红心事件（多 NPC 合并为一条；仅包含心级 >= 1 的 NPC）。
class SeasonHeartEventHighlight extends SeasonHighlight {
  const SeasonHeartEventHighlight({
    required super.gameDay,
    required super.dayOfSeason,
    required this.npcs,
  });

  final List<SeasonHeartEventNpc> npcs;
}

/// 技能升级。
class SeasonSkillLevelUpHighlight extends SeasonHighlight {
  const SeasonSkillLevelUpHighlight({
    required super.gameDay,
    required super.dayOfSeason,
    required this.skillName,
    required this.levelAfter,
    required this.professionName,
  });

  final String? skillName;
  final int? levelAfter;
  final String? professionName;
}

/// 里程碑事件。
class SeasonMilestoneHighlight extends SeasonHighlight {
  const SeasonMilestoneHighlight({
    required super.gameDay,
    required super.dayOfSeason,
    required this.bundleName,
    required this.areaName,
    required this.projectName,
  });

  final String? bundleName;
  final String? areaName;
  final String? projectName;
}

/// 特别订单完成。
class SeasonSpecialOrderHighlight extends SeasonHighlight {
  const SeasonSpecialOrderHighlight({
    required super.gameDay,
    required super.dayOfSeason,
    required this.questName,
  });

  final String? questName;
}
