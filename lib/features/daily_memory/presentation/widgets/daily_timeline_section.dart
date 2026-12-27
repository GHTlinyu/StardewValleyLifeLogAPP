import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_timeline_node.dart';
import 'package:stardew_valley_life_log_app/shared/widgets/section_header.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/utils/daily_memory_copy.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 生活时间轴区块：展示聚合后的时间轴节点。
class DailyTimelineSection extends StatelessWidget {
  const DailyTimelineSection({
    super.key,
    required this.nodes,
    required this.copy,
  });

  final List<DailyTimelineNode> nodes;
  final DailyMemoryCopy copy;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<DailyTimelineNodeCopy> nodeCopies = nodes
        .map(copy.buildTimelineNode)
        .toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SectionHeader(
          icon: Icons.timeline,
          title: l10n.dailyMemoryTimelineTitle,
        ),
        const SizedBox(height: 8),
        if (nodes.isEmpty)
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text(
                  l10n.dailyMemoryTimelineEmpty,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          )
        else
          Column(
            children: List<Widget>.generate(
              nodes.length,
              (int index) => _TimelineTile(
                group: nodes[index].group,
                copy: nodeCopies[index],
                isLast: index == nodes.length - 1,
              ),
              growable: false,
            ),
          ),
      ],
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({
    required this.group,
    required this.copy,
    required this.isLast,
  });

  final TimelineGroup group;
  final DailyTimelineNodeCopy copy;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            width: 52,
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    copy.startTime,
                    style: textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (copy.hasTimeRange)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        '– ${copy.endTime}',
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 20,
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 11),
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colorScheme.primary,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.only(top: 4),
                      color: colorScheme.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
              child: Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          _iconForGroup(group),
                          size: 20,
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              copy.title,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              copy.description,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

IconData _iconForGroup(TimelineGroup group) {
  return switch (group) {
    TimelineGroup.farmCare => Icons.water_drop_outlined,
    TimelineGroup.planting => Icons.yard_outlined,
    TimelineGroup.harvesting => Icons.agriculture_outlined,
    TimelineGroup.woodcutting => Icons.forest_outlined,
    TimelineGroup.animalCare => Icons.pets_outlined,
    TimelineGroup.artisanGoods => Icons.precision_manufacturing_outlined,
    TimelineGroup.mining => Icons.terrain_outlined,
    TimelineGroup.villagerTalk => Icons.forum_outlined,
    TimelineGroup.heartEvent => Icons.favorite_border,
    TimelineGroup.outfitChange => Icons.checkroom_outlined,
    TimelineGroup.tvWatching => Icons.tv_outlined,
    TimelineGroup.homeDecoration => Icons.weekend_outlined,
    TimelineGroup.phoneCall => Icons.phone_in_talk_outlined,
    TimelineGroup.calendarViewing => Icons.calendar_month_outlined,
    TimelineGroup.shopping => Icons.shopping_cart_outlined,
    TimelineGroup.selling => Icons.sell_outlined,
    TimelineGroup.exploration => Icons.explore_outlined,
    TimelineGroup.crafting => Icons.handyman_outlined,
    TimelineGroup.cooking => Icons.restaurant_outlined,
    TimelineGroup.donation => Icons.museum_outlined,
    TimelineGroup.quest => Icons.assignment_outlined,
    TimelineGroup.milestone => Icons.emoji_events_outlined,
    TimelineGroup.skillLevelUp => Icons.trending_up,
    TimelineGroup.fainted => Icons.personal_injury_outlined,
    TimelineGroup.other => Icons.auto_stories_outlined,
  };
}
