import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_activity_category.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';

/// 事件活动分类规则：只依赖事件类型与数据库分类，与数据库查询、总结文案解耦。
///
/// 新增事件类型时，在此登记对应规则即可参与活动统计与概览生成；
/// 未登记的事件类型不会进入活动统计，但仍可被时间轴/重要时刻规则识别。
class EventActivityRule {
  const EventActivityRule({
    required this.eventType,
    this.dbCategories,
    required this.category,
    this.countsAsActivity = true,
  });

  final String eventType;

  /// 需要匹配的 `game_events.category` 集合；为 null 时匹配该事件类型的所有分类。
  final Set<String>? dbCategories;
  final DailyActivityCategory category;

  /// 是否计入活动次数（概览主活动与活动细节统计）。
  ///
  /// 被动或衍生事件（例如每日未对话导致的好感度衰减）可设为 false，
  /// 仅保留分类信息，不影响当天的主要活动判断。
  final bool countsAsActivity;

  bool matches(DailyEvent event) =>
      event.eventType == eventType &&
      (dbCategories == null || dbCategories!.contains(event.category));
}

/// 活动分类规则表（按顺序匹配，命中第一条即停止）。
const List<EventActivityRule> eventActivityRules = <EventActivityRule>[
  // 农场经营
  EventActivityRule(
    eventType: 'crop_planting',
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'crop_watering',
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'crop_fertilizing',
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'tree_planting',
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'grass_planting',
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'crop_harvest',
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'tree_chopped',
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'animal_petted',
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'animal_produce_collected',
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'artisan_goods_harvest',
    category: DailyActivityCategory.farming,
  ),
  // 锄头：翻耕土地属于农场经营，其余挖掘属于探索收集
  EventActivityRule(
    eventType: 'hoe_digging',
    dbCategories: <String>{'tillage'},
    category: DailyActivityCategory.farming,
  ),
  EventActivityRule(
    eventType: 'hoe_digging',
    category: DailyActivityCategory.exploration,
  ),

  // 矿洞探险
  EventActivityRule(
    eventType: 'ore_mined',
    category: DailyActivityCategory.mining,
  ),
  EventActivityRule(
    eventType: 'monster_defeated',
    category: DailyActivityCategory.mining,
  ),
  EventActivityRule(
    eventType: 'bomb_exploded',
    category: DailyActivityCategory.mining,
  ),

  // 社交生活（好感度变化为衍生事件，不单独计入活动次数）
  EventActivityRule(
    eventType: 'npc_dialogue',
    category: DailyActivityCategory.social,
  ),
  EventActivityRule(
    eventType: 'npc_gift',
    category: DailyActivityCategory.social,
  ),
  EventActivityRule(
    eventType: 'npc_heart_event',
    category: DailyActivityCategory.social,
  ),
  EventActivityRule(
    eventType: 'phone_call',
    category: DailyActivityCategory.social,
  ),
  EventActivityRule(
    eventType: 'npc_friendship_changed',
    category: DailyActivityCategory.social,
    countsAsActivity: false,
  ),

  // 商业活动
  EventActivityRule(
    eventType: 'item_purchased',
    category: DailyActivityCategory.commerce,
  ),
  EventActivityRule(
    eventType: 'item_sold',
    category: DailyActivityCategory.commerce,
  ),

  // 探索收集
  EventActivityRule(
    eventType: 'forage_collected',
    category: DailyActivityCategory.exploration,
  ),
  EventActivityRule(
    eventType: 'fish_caught',
    category: DailyActivityCategory.exploration,
  ),
  EventActivityRule(
    eventType: 'trash_can_search',
    category: DailyActivityCategory.exploration,
  ),

  // 成长进步
  EventActivityRule(
    eventType: 'skill_level_up',
    category: DailyActivityCategory.growth,
  ),
  EventActivityRule(
    eventType: 'quest_event',
    category: DailyActivityCategory.growth,
  ),
  EventActivityRule(
    eventType: 'museum_donation_event',
    category: DailyActivityCategory.growth,
  ),
  EventActivityRule(
    eventType: 'milestone_event',
    category: DailyActivityCategory.growth,
  ),

  // 生活制作（补充分类：手工制作与烹饪）
  EventActivityRule(
    eventType: 'item_crafted',
    category: DailyActivityCategory.crafting,
  ),
  EventActivityRule(
    eventType: 'item_cooked',
    category: DailyActivityCategory.crafting,
  ),

  // 休闲生活（补充分类：穿搭、看电视、装修、看日历）
  EventActivityRule(
    eventType: 'player_outfit_changed',
    category: DailyActivityCategory.leisure,
  ),
  EventActivityRule(
    eventType: 'tv_watched',
    category: DailyActivityCategory.leisure,
  ),
  EventActivityRule(
    eventType: 'home_decoration',
    category: DailyActivityCategory.leisure,
  ),
  EventActivityRule(
    eventType: 'calendar_viewed',
    category: DailyActivityCategory.leisure,
  ),
];

/// 查找事件命中的第一条活动分类规则；未登记时返回 null。
EventActivityRule? matchActivityRule(DailyEvent event) {
  for (final EventActivityRule rule in eventActivityRules) {
    if (rule.matches(event)) {
      return rule;
    }
  }
  return null;
}
