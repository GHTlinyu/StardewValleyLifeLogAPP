import 'package:drift/drift.dart';

/// 公共事件表 `game_events`。
class GameEvents extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get eventType => text()();

  TextColumn get category => text()();

  TextColumn get saveId => text()();

  TextColumn get gameDay => text()();

  TextColumn get gameTime => text()();

  /// 现实时间，按 ISO 8601 文本存储（Microsoft.Data.Sqlite 默认格式）。
  TextColumn get occurredAt => text()();

  TextColumn get whichFarm => text().withDefault(const Constant(''))();

  TextColumn get locationName => text().nullable()();

  IntColumn get tileX => integer().nullable()();

  IntColumn get tileY => integer().nullable()();

  /// 事件发生地点上下文的天气代码（sunny/rainy/stormy/snowy/windy/green_rain）。
  TextColumn get weather => text().nullable()();

  /// 玩家当天运势原始数值（Game1.player.DailyLuck，通常范围 -0.2~0.2）。
  RealColumn get dailyLuck => real().nullable()();
}
