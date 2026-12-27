import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event_details.dart';

/// 每日记忆使用的单条原始事件（按时间顺序排列）。
class DailyEvent {
  const DailyEvent({
    required this.id,
    required this.eventType,
    required this.category,
    required this.gameTime,
    this.locationName,
    this.weather,
    this.tileX,
    this.tileY,
    this.details,
  });

  final int id;
  final String eventType;
  final String category;

  /// 游戏内时间文本，例如 `06:00`。
  final String gameTime;
  final String? locationName;
  final String? weather;
  final int? tileX;
  final int? tileY;
  final DailyEventDetails? details;

  /// 游戏内时间对应的分钟数；无法解析时为 null。
  int? get gameTimeMinutes => parseGameTimeMinutes(gameTime);
}

final RegExp _gameTimePattern = RegExp(r'^\s*(\d{1,2}):(\d{2})\s*$');

/// 将 `H:mm` / `HH:mm` 格式的游戏时间解析为从 00:00 起的分钟数。
int? parseGameTimeMinutes(String value) {
  final RegExpMatch? match = _gameTimePattern.firstMatch(value);
  if (match == null) {
    return null;
  }
  final int hour = int.parse(match.group(1)!);
  final int minute = int.parse(match.group(2)!);
  return hour * 60 + minute;
}
