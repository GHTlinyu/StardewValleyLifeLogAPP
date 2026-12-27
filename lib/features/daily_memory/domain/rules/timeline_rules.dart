import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_timeline_node.dart';

/// 时间轴聚合时间窗口：同组相邻事件在游戏内间隔不超过该分钟数时合并为一个节点。
const int timelineAggregationGapMinutes = 60;

/// 事件时间轴分组规则：决定底层事件聚合到哪个时间轴节点。
///
/// [group] 为 null 表示该事件不单独生成时间轴节点（仅参与统计/亮点识别）。
class EventTimelineRule {
  const EventTimelineRule({
    required this.eventType,
    this.dbCategories,
    required this.group,
  });

  final String eventType;
  final Set<String>? dbCategories;
  final TimelineGroup? group;

  bool matches(DailyEvent event) =>
      event.eventType == eventType &&
      (dbCategories == null || dbCategories!.contains(event.category));
}

/// 时间轴分组规则表（按顺序匹配，命中第一条即停止）。
const List<EventTimelineRule> eventTimelineRules = <EventTimelineRule>[
  // 照料农田：翻耕、浇水、施肥
  EventTimelineRule(
    eventType: 'hoe_digging',
    dbCategories: <String>{'tillage'},
    group: TimelineGroup.farmCare,
  ),
  EventTimelineRule(eventType: 'crop_watering', group: TimelineGroup.farmCare),
  EventTimelineRule(
    eventType: 'crop_fertilizing',
    group: TimelineGroup.farmCare,
  ),

  // 播种栽种
  EventTimelineRule(eventType: 'crop_planting', group: TimelineGroup.planting),
  EventTimelineRule(eventType: 'tree_planting', group: TimelineGroup.planting),
  EventTimelineRule(eventType: 'grass_planting', group: TimelineGroup.planting),

  // 收获与农场生产
  EventTimelineRule(eventType: 'crop_harvest', group: TimelineGroup.harvesting),
  EventTimelineRule(
    eventType: 'tree_chopped',
    group: TimelineGroup.woodcutting,
  ),
  EventTimelineRule(
    eventType: 'animal_petted',
    group: TimelineGroup.animalCare,
  ),
  EventTimelineRule(
    eventType: 'animal_produce_collected',
    group: TimelineGroup.animalCare,
  ),
  EventTimelineRule(
    eventType: 'artisan_goods_harvest',
    group: TimelineGroup.artisanGoods,
  ),

  // 矿洞探险
  EventTimelineRule(eventType: 'ore_mined', group: TimelineGroup.mining),
  EventTimelineRule(eventType: 'monster_defeated', group: TimelineGroup.mining),
  EventTimelineRule(eventType: 'bomb_exploded', group: TimelineGroup.mining),

  // 社交：对话与送礼聚合为「村民交流」；好感度变化为衍生事件，不单独展示
  EventTimelineRule(
    eventType: 'npc_dialogue',
    group: TimelineGroup.villagerTalk,
  ),
  EventTimelineRule(eventType: 'npc_gift', group: TimelineGroup.villagerTalk),
  EventTimelineRule(
    eventType: 'npc_heart_event',
    group: TimelineGroup.heartEvent,
  ),
  EventTimelineRule(eventType: 'phone_call', group: TimelineGroup.phoneCall),
  EventTimelineRule(eventType: 'npc_friendship_changed', group: null),

  // 商业活动
  EventTimelineRule(eventType: 'item_purchased', group: TimelineGroup.shopping),
  EventTimelineRule(eventType: 'item_sold', group: TimelineGroup.selling),

  // 探索收集
  EventTimelineRule(
    eventType: 'forage_collected',
    group: TimelineGroup.exploration,
  ),
  EventTimelineRule(eventType: 'fish_caught', group: TimelineGroup.exploration),
  EventTimelineRule(
    eventType: 'trash_can_search',
    group: TimelineGroup.exploration,
  ),
  EventTimelineRule(eventType: 'hoe_digging', group: TimelineGroup.exploration),

  // 生活制作
  EventTimelineRule(eventType: 'item_crafted', group: TimelineGroup.crafting),
  EventTimelineRule(eventType: 'item_cooked', group: TimelineGroup.cooking),

  // 休闲生活：更换穿搭、看电视、布置家居、查看日历
  EventTimelineRule(
    eventType: 'player_outfit_changed',
    group: TimelineGroup.outfitChange,
  ),
  EventTimelineRule(eventType: 'tv_watched', group: TimelineGroup.tvWatching),
  EventTimelineRule(
    eventType: 'home_decoration',
    group: TimelineGroup.homeDecoration,
  ),
  EventTimelineRule(
    eventType: 'calendar_viewed',
    group: TimelineGroup.calendarViewing,
  ),

  // 成长与重要事件
  EventTimelineRule(
    eventType: 'museum_donation_event',
    group: TimelineGroup.donation,
  ),
  EventTimelineRule(eventType: 'quest_event', group: TimelineGroup.quest),
  EventTimelineRule(
    eventType: 'milestone_event',
    group: TimelineGroup.milestone,
  ),
  EventTimelineRule(
    eventType: 'skill_level_up',
    group: TimelineGroup.skillLevelUp,
  ),

  // 意外事件
  EventTimelineRule(eventType: 'player_fainted', group: TimelineGroup.fainted),
];

/// 查找事件对应的时间轴分组；显式隐藏返回 null，未登记返回 [TimelineGroup.other]。
TimelineGroup? resolveTimelineGroup(DailyEvent event) {
  for (final EventTimelineRule rule in eventTimelineRules) {
    if (rule.matches(event)) {
      return rule.group;
    }
  }
  return TimelineGroup.other;
}
