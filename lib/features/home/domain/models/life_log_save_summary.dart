/// 首页存档摘要：存档 ID 及其第一条事件的游戏时间与现实时间。
class LifeLogSaveSummary {
  const LifeLogSaveSummary({
    required this.saveId,
    required this.firstGameDay,
    required this.firstGameTime,
    required this.firstOccurredAt,
  });

  final String saveId;

  /// 归档第一条事件的游戏日期文本（`game_day`）。
  final String firstGameDay;

  /// 归档第一条事件的游戏内时间文本（`game_time`）。
  final String firstGameTime;

  /// 归档第一条事件的现实发生时间原始文本（`occurred_at`）。
  final String firstOccurredAt;
}
