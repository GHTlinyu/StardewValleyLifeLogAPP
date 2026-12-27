import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_activity_features.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_gains.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_highlight.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_timeline_node.dart';

/// 单日记忆报告：规则引擎输出，不含任何本地化文案。
class DailyMemoryReport {
  const DailyMemoryReport({
    this.weather,
    this.features = const DailyActivityFeatures(),
    this.timeline = const <DailyTimelineNode>[],
    this.gains = const DailyGains(),
    this.highlights = const <DailyHighlight>[],
  });

  const DailyMemoryReport.empty() : this();

  /// 当天出现最多的非空天气代码。
  final String? weather;
  final DailyActivityFeatures features;
  final List<DailyTimelineNode> timeline;
  final DailyGains gains;
  final List<DailyHighlight> highlights;

  bool get hasEvents => features.totalEvents > 0;
}
