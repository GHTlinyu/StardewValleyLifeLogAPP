import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_memory_report.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/services/daily_activity_feature_extractor.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/services/daily_gains_extractor.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/services/highlight_detector.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/services/timeline_aggregator.dart';

/// 每日记忆规则引擎：事件统计 + 规则识别，输出不含文案的结构化报告。
class DailyMemoryEngine {
  const DailyMemoryEngine();

  DailyMemoryReport build(List<DailyEvent> events) {
    return DailyMemoryReport(
      weather: _mostFrequentWeather(events),
      features: extractDailyActivityFeatures(events),
      timeline: aggregateTimeline(events),
      gains: extractDailyGains(events),
      highlights: detectDailyHighlights(events),
    );
  }
}

String? _mostFrequentWeather(List<DailyEvent> events) {
  final Map<String, int> counts = <String, int>{};
  for (final DailyEvent event in events) {
    final String? weather = event.weather?.trim();
    if (weather == null || weather.isEmpty) {
      continue;
    }
    counts.update(weather, (int count) => count + 1, ifAbsent: () => 1);
  }
  if (counts.isEmpty) {
    return null;
  }
  String best = counts.keys.first;
  int bestCount = counts[best]!;
  for (final MapEntry<String, int> entry in counts.entries) {
    if (entry.value > bestCount) {
      best = entry.key;
      bestCount = entry.value;
    }
  }
  return best;
}
