import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event_details.dart';

/// 季节回忆使用的单条原始事件（按发生时间顺序排列）。
class SeasonEvent {
  const SeasonEvent({
    required this.id,
    required this.eventType,
    required this.category,
    required this.gameDay,
    this.details,
  });

  final int id;
  final String eventType;
  final String category;
  final String gameDay;
  final SeasonEventDetails? details;

  StardewDate? get date => parseStardewDate(gameDay);
}
