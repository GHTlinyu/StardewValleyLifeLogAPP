import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_first_milestone.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_highlight.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_memory_report.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/services/season_highlight_detector.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/services/season_stats_extractor.dart';

/// 季节回忆规则引擎：事件统计 + 规则识别，输出不含文案的结构化报告。
class SeasonMemoryEngine {
  const SeasonMemoryEngine();

  SeasonMemoryReport build({
    required StardewSeasonId season,
    required List<SeasonEvent> events,
    required Map<SeasonFirstMilestone, String> firstOccurrenceDays,
  }) {
    final SeasonStatsResult stats = extractSeasonStats(events);
    final List<SeasonHighlight> highlights = detectSeasonHighlights(
      season: season,
      events: events,
      firstOccurrenceDays: firstOccurrenceDays,
    );
    final int recordedDayCount = events
        .map((SeasonEvent event) => event.gameDay)
        .toSet()
        .length;
    return SeasonMemoryReport(
      season: season,
      recordedDayCount: recordedDayCount,
      farming: stats.farming,
      mining: stats.mining,
      social: stats.social,
      economy: stats.economy,
      exploration: stats.exploration,
      growth: stats.growth,
      leisure: stats.leisure,
      npcReview: stats.npcReview,
      rankedDomains: stats.rankedDomains,
      primaryDomain: stats.primaryDomain,
      secondaryDomain: stats.secondaryDomain,
      highlights: highlights,
    );
  }
}
