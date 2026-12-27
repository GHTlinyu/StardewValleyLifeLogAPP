import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event_detail.dart';

/// 游戏日志事件：`game_events` 公共字段与对应详情。
class LifeLogEvent {
  const LifeLogEvent({
    required this.id,
    required this.eventType,
    required this.category,
    required this.saveId,
    required this.gameDay,
    required this.gameTime,
    required this.occurredAt,
    required this.whichFarm,
    this.locationName,
    this.tileX,
    this.tileY,
    this.weather,
    this.dailyLuck,
    this.detail,
  });

  final int id;
  final String eventType;
  final String category;
  final String saveId;
  final String gameDay;
  final String gameTime;
  final DateTime? occurredAt;
  final String whichFarm;
  final String? locationName;
  final int? tileX;
  final int? tileY;

  /// 事件发生地点上下文的天气代码（sunny/rainy/stormy/snowy/windy/green_rain）。
  final String? weather;

  /// 玩家当天运势原始数值（通常 -0.2~0.2）。
  final double? dailyLuck;

  /// 事件详情；详情缺失或未知事件类型时为 null。
  final LifeLogEventDetail? detail;
}
