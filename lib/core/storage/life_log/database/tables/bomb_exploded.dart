import 'package:drift/drift.dart';

/// `bomb_explosion_event_details`：炸弹爆炸详情（1:1）。
class BombExplosionEventDetails extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get bombId => text()();

  TextColumn get bombName => text()();

  IntColumn get radius => integer()();
}

/// `bomb_explosion_event_destroyed_objects`：炸弹爆炸被摧毁物记录（1:N）。
class BombExplosionEventDestroyedObjects extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get targetType => text()();

  TextColumn get targetId => text()();

  TextColumn get targetName => text()();

  IntColumn get quantity => integer()();
}

/// `bomb_explosion_event_drops`：炸弹爆炸掉落记录（1:N）。
class BombExplosionEventDrops extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gameEventId => integer()();

  TextColumn get itemId => text()();

  TextColumn get itemName => text()();

  IntColumn get quantity => integer()();
}
