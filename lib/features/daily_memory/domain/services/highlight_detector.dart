import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event_details.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_highlight.dart';

/// 每日概览最多展示的重要时刻数量。
const int maxDailyHighlights = 3;

/// 好感度每颗心对应的点数。
const int _friendshipPointsPerHeart = 250;

/// 重要时刻优先级（数值越大越优先展示）。
abstract final class _HighlightPriority {
  static const int milestone = 100;
  static const int skillLevelUp = 90;
  static const int heartEvent = 88;
  static const int specialOrder = 85;
  static const int questCompleted = 80;
  static const int museumDonation = 70;
  static const int friendshipHeart = 65;
  static const int perfectFish = 60;
  static const int fainted = 40;
}

/// 识别当天值得纪念的重要时刻，并按优先级排序后截取前 [maxDailyHighlights] 条。
List<DailyHighlight> detectDailyHighlights(List<DailyEvent> events) {
  final List<_RankedHighlight> ranked = <_RankedHighlight>[];

  for (int order = 0; order < events.length; order++) {
    final DailyEvent event = events[order];
    final DailyEventDetails? details = event.details;

    switch (event.eventType) {
      case 'milestone_event':
        ranked.add(
          _RankedHighlight(
            priority: _HighlightPriority.milestone,
            order: order,
            highlight: MilestoneHighlight(
              bundleName: details is MilestoneDetails
                  ? _nonEmpty(details.bundleName)
                  : null,
              areaName: details is MilestoneDetails
                  ? _nonEmpty(details.areaName)
                  : null,
              projectName: details is MilestoneDetails
                  ? _nonEmpty(details.projectName)
                  : null,
            ),
          ),
        );
      case 'skill_level_up':
        final SkillLevelUpDetails? skill = details is SkillLevelUpDetails
            ? details
            : null;
        ranked.add(
          _RankedHighlight(
            priority: _HighlightPriority.skillLevelUp,
            order: order,
            highlight: SkillLevelUpHighlight(
              skillName: _nonEmpty(skill?.skillName),
              levelAfter: skill?.levelAfter,
              professionName: _nonEmpty(skill?.professionName),
            ),
          ),
        );
      case 'quest_event':
        if (details is QuestDetails && details.status == 'completed') {
          final bool isSpecialOrder =
              event.category == 'special_order' ||
              details.questId.startsWith('special_order_');
          ranked.add(
            _RankedHighlight(
              priority: isSpecialOrder
                  ? _HighlightPriority.specialOrder
                  : _HighlightPriority.questCompleted,
              order: order,
              highlight: QuestCompletedHighlight(
                questName: _nonEmpty(details.questName),
                isSpecialOrder: isSpecialOrder,
              ),
            ),
          );
        }
      case 'museum_donation_event':
        ranked.add(
          _RankedHighlight(
            priority: _HighlightPriority.museumDonation,
            order: order,
            highlight: MuseumDonationHighlight(
              itemName: details is MuseumDonationDetails
                  ? _nonEmpty(details.itemName)
                  : null,
            ),
          ),
        );
      case 'npc_heart_event':
        if (details is NpcHeartEventDetails) {
          final List<NpcHeartEventNpc> highlighted = details.npcs
              .where(
                (NpcHeartEventNpc npc) =>
                    npc.heartLevel >= 1 && npc.npcName.trim().isNotEmpty,
              )
              .map(
                (NpcHeartEventNpc npc) => NpcHeartEventNpc(
                  npcName: npc.npcName.trim(),
                  heartLevel: npc.heartLevel,
                ),
              )
              .toList(growable: false);
          if (highlighted.isNotEmpty) {
            ranked.add(
              _RankedHighlight(
                priority: _HighlightPriority.heartEvent,
                order: order,
                highlight: HeartEventHighlight(
                  npcs: List.unmodifiable(highlighted),
                ),
              ),
            );
          }
        }
      case 'npc_friendship_changed':
        if (details is NpcFriendshipDetails && details.friendshipChange > 0) {
          final int beforeHearts =
              details.friendshipBefore ~/ _friendshipPointsPerHeart;
          final int afterHearts =
              details.friendshipAfter ~/ _friendshipPointsPerHeart;
          if (afterHearts > beforeHearts && details.npcName.trim().isNotEmpty) {
            ranked.add(
              _RankedHighlight(
                priority: _HighlightPriority.friendshipHeart,
                order: order,
                highlight: FriendshipHeartHighlight(
                  npcName: details.npcName.trim(),
                  heartsAfter: afterHearts,
                ),
              ),
            );
          }
        }
      case 'fish_caught':
        if (event.category == 'success' &&
            details is FishCaughtDetails &&
            details.isPerfect) {
          ranked.add(
            _RankedHighlight(
              priority: _HighlightPriority.perfectFish,
              order: order,
              highlight: PerfectFishHighlight(
                itemName: _nonEmpty(details.itemName),
              ),
            ),
          );
        }
      case 'player_fainted':
        final PlayerFaintedDetails? fainted = details is PlayerFaintedDetails
            ? details
            : null;
        ranked.add(
          _RankedHighlight(
            priority: _HighlightPriority.fainted,
            order: order,
            highlight: FaintedHighlight(
              category: event.category,
              monsterName: _nonEmpty(fainted?.monsterName),
              floorLevel: fainted?.floorLevel,
            ),
          ),
        );
    }
  }

  ranked.sort((_RankedHighlight a, _RankedHighlight b) {
    final int byPriority = b.priority.compareTo(a.priority);
    return byPriority != 0 ? byPriority : a.order.compareTo(b.order);
  });

  return ranked
      .take(maxDailyHighlights)
      .map((_RankedHighlight item) => item.highlight)
      .toList(growable: false);
}

String? _nonEmpty(String? value) {
  final String? trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

class _RankedHighlight {
  const _RankedHighlight({
    required this.priority,
    required this.order,
    required this.highlight,
  });

  final int priority;
  final int order;
  final DailyHighlight highlight;
}
