import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_timeline_node.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/rules/timeline_rules.dart';

/// 将按时间排序的底层事件聚合为生活时间轴节点。
///
/// 相邻事件属于同一时间轴分组，且游戏内时间间隔不超过
/// [timelineAggregationGapMinutes] 时合并；否则开启新节点，
/// 以在合并重复活动的同时保留一天的先后顺序。
List<DailyTimelineNode> aggregateTimeline(List<DailyEvent> events) {
  final List<_MutableTimelineNode> nodes = <_MutableTimelineNode>[];

  for (final DailyEvent event in events) {
    final TimelineGroup? group = resolveTimelineGroup(event);
    if (group == null) {
      continue;
    }

    final int? minutes = event.gameTimeMinutes;
    final _MutableTimelineNode? current = nodes.isEmpty ? null : nodes.last;
    if (current != null &&
        current.group == group &&
        _isWithinGap(current.lastMinutes, minutes)) {
      current.events.add(event);
      current.endTime = event.gameTime;
      current.lastMinutes = minutes ?? current.lastMinutes;
    } else {
      nodes.add(
        _MutableTimelineNode(
          group: group,
          events: <DailyEvent>[event],
          startTime: event.gameTime,
          endTime: event.gameTime,
          lastMinutes: minutes,
        ),
      );
    }
  }

  return nodes
      .map(
        (_MutableTimelineNode node) => DailyTimelineNode(
          group: node.group,
          events: List.unmodifiable(node.events),
          startTime: node.startTime,
          endTime: node.endTime,
        ),
      )
      .toList(growable: false);
}

bool _isWithinGap(int? lastMinutes, int? currentMinutes) {
  if (lastMinutes == null || currentMinutes == null) {
    // 无法解析时间时按事件顺序视为连续。
    return true;
  }
  final int diff = currentMinutes - lastMinutes;
  if (diff < 0) {
    // 跨午夜或时间回绕，视为连续。
    return true;
  }
  return diff <= timelineAggregationGapMinutes;
}

class _MutableTimelineNode {
  _MutableTimelineNode({
    required this.group,
    required this.events,
    required this.startTime,
    required this.endTime,
    required this.lastMinutes,
  });

  final TimelineGroup group;
  final List<DailyEvent> events;
  final String startTime;
  String endTime;
  int? lastMinutes;
}
