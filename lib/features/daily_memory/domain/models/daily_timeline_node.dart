import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';

/// 生活时间轴的聚合分组。
enum TimelineGroup {
  farmCare,
  planting,
  harvesting,
  woodcutting,
  animalCare,
  artisanGoods,
  mining,
  villagerTalk,
  heartEvent,
  outfitChange,
  tvWatching,
  homeDecoration,
  phoneCall,
  calendarViewing,
  shopping,
  selling,
  exploration,
  crafting,
  cooking,
  donation,
  quest,
  milestone,
  skillLevelUp,
  fainted,
  other,
}

/// 生活时间轴节点：由一组相邻的同类底层事件聚合而成。
class DailyTimelineNode {
  const DailyTimelineNode({
    required this.group,
    required this.events,
    required this.startTime,
    required this.endTime,
  });

  final TimelineGroup group;
  final List<DailyEvent> events;

  /// 节点内第一条事件的游戏内时间文本。
  final String startTime;

  /// 节点内最后一条事件的游戏内时间文本。
  final String endTime;
}
