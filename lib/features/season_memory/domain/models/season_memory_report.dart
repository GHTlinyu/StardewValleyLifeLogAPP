import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_domain_stats.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_highlight.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_npc_review.dart';

/// 单季回忆报告：规则引擎输出，不含任何本地化文案。
class SeasonMemoryReport {
  const SeasonMemoryReport({
    required this.season,
    this.recordedDayCount = 0,
    this.farming = const SeasonFarmingStats(),
    this.mining = const SeasonMiningStats(),
    this.social = const SeasonSocialStats(),
    this.economy = const SeasonEconomyStats(),
    this.exploration = const SeasonExplorationStats(),
    this.growth = const SeasonGrowthStats(),
    this.leisure = const SeasonLeisureStats(),
    this.npcReview = const SeasonNpcReview(),
    this.rankedDomains = const <SeasonLifeDomain>[],
    this.primaryDomain,
    this.secondaryDomain,
    this.highlights = const <SeasonHighlight>[],
  });

  final StardewSeasonId season;

  /// 当季有事件记录的游戏天数。
  final int recordedDayCount;

  final SeasonFarmingStats farming;
  final SeasonMiningStats mining;
  final SeasonSocialStats social;
  final SeasonEconomyStats economy;
  final SeasonExplorationStats exploration;
  final SeasonGrowthStats growth;
  final SeasonLeisureStats leisure;
  final SeasonNpcReview npcReview;

  /// 按领域活跃次数从高到低排序的生活领域。
  final List<SeasonLifeDomain> rankedDomains;
  final SeasonLifeDomain? primaryDomain;
  final SeasonLifeDomain? secondaryDomain;

  /// 按日期先后排列的季节重要时刻。
  final List<SeasonHighlight> highlights;
}
