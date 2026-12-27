import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event_details.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_first_milestone.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_highlight.dart';

const Set<String> _mineEventTypes = <String>{
  'ore_mined',
  'monster_defeated',
  'bomb_exploded',
};

/// 识别季节重要时刻：全存档首次事件（发生在当季时展示）、技能升级、
/// 里程碑、特别订单完成与 NPC 红心事件，按日期先后排列。
List<SeasonHighlight> detectSeasonHighlights({
  required StardewSeasonId season,
  required List<SeasonEvent> events,
  required Map<SeasonFirstMilestone, String> firstOccurrenceDays,
}) {
  final List<_SeasonHighlightEntry> entries = <_SeasonHighlightEntry>[];
  final Set<int> usedEventIndices = <int>{};

  String? firstDayInSeason(SeasonFirstMilestone milestone) {
    final String? gameDay = firstOccurrenceDays[milestone];
    if (gameDay == null) {
      return null;
    }
    final StardewDate? date = parseStardewDate(gameDay);
    if (date == null || date.seasonId != season) {
      return null;
    }
    return gameDay;
  }

  int indexOfFirst(bool Function(SeasonEvent event) test) {
    for (int index = 0; index < events.length; index++) {
      if (test(events[index])) {
        return index;
      }
    }
    return -1;
  }

  void addFirstHighlight({
    required String gameDay,
    required int eventIndex,
    required SeasonHighlight highlight,
  }) {
    final int dayOfSeason = parseStardewDate(gameDay)!.day;
    if (eventIndex >= 0) {
      usedEventIndices.add(eventIndex);
    }
    entries.add(
      _SeasonHighlightEntry(
        highlight: highlight,
        dayOfSeason: dayOfSeason,
        orderIndex: eventIndex >= 0 ? eventIndex : events.length,
      ),
    );
  }

  // 第一次收获农作物（game_events.category = crop，含巨型作物）
  final String? firstHarvestDay = firstDayInSeason(
    SeasonFirstMilestone.cropHarvest,
  );
  if (firstHarvestDay != null) {
    int index = indexOfFirst(
      (SeasonEvent event) =>
          event.eventType == 'crop_harvest' &&
          event.category == 'crop' &&
          event.gameDay == firstHarvestDay,
    );
    if (index < 0) {
      index = indexOfFirst(
        (SeasonEvent event) =>
            event.eventType == 'crop_harvest' &&
            event.gameDay == firstHarvestDay,
      );
    }
    String? itemName;
    if (index >= 0) {
      final Object? details = events[index].details;
      if (details is SeasonCropHarvestDetails) {
        itemName = _nonEmpty(details.itemName);
      }
    }
    addFirstHighlight(
      gameDay: firstHarvestDay,
      eventIndex: index,
      highlight: FirstCropHarvestHighlight(
        gameDay: firstHarvestDay,
        dayOfSeason: parseStardewDate(firstHarvestDay)!.day,
        itemName: itemName,
      ),
    );
  }

  // 第一次进入矿洞（首次挖矿 / 战斗 / 炸弹事件）
  final String? firstMineDay = firstDayInSeason(SeasonFirstMilestone.mineVisit);
  if (firstMineDay != null) {
    final int index = indexOfFirst(
      (SeasonEvent event) =>
          event.gameDay == firstMineDay &&
          _mineEventTypes.contains(event.eventType),
    );
    addFirstHighlight(
      gameDay: firstMineDay,
      eventIndex: index,
      highlight: FirstMineVisitHighlight(
        gameDay: firstMineDay,
        dayOfSeason: parseStardewDate(firstMineDay)!.day,
      ),
    );
  }

  // 第一次钓到鱼
  final String? firstFishDay = firstDayInSeason(SeasonFirstMilestone.fishCatch);
  if (firstFishDay != null) {
    final int index = indexOfFirst(
      (SeasonEvent event) =>
          event.eventType == 'fish_caught' &&
          event.category == 'success' &&
          event.gameDay == firstFishDay,
    );
    String? itemName;
    if (index >= 0) {
      final Object? details = events[index].details;
      if (details is SeasonFishDetails) {
        itemName = _nonEmpty(details.itemName);
      }
    }
    addFirstHighlight(
      gameDay: firstFishDay,
      eventIndex: index,
      highlight: FirstFishCatchHighlight(
        gameDay: firstFishDay,
        dayOfSeason: parseStardewDate(firstFishDay)!.day,
        itemName: itemName,
      ),
    );
  }

  // 第一次向博物馆捐赠
  final String? firstMuseumDay = firstDayInSeason(
    SeasonFirstMilestone.museumDonation,
  );
  if (firstMuseumDay != null) {
    final int index = indexOfFirst(
      (SeasonEvent event) =>
          event.eventType == 'museum_donation_event' &&
          event.gameDay == firstMuseumDay,
    );
    String? itemName;
    if (index >= 0) {
      final Object? details = events[index].details;
      if (details is SeasonMuseumDetails) {
        itemName = _nonEmpty(details.itemName);
      }
    }
    addFirstHighlight(
      gameDay: firstMuseumDay,
      eventIndex: index,
      highlight: FirstMuseumDonationHighlight(
        gameDay: firstMuseumDay,
        dayOfSeason: parseStardewDate(firstMuseumDay)!.day,
        itemName: itemName,
      ),
    );
  }

  // 完成第一个任务
  final String? firstQuestDay = firstDayInSeason(
    SeasonFirstMilestone.questCompleted,
  );
  if (firstQuestDay != null) {
    final int index = indexOfFirst((SeasonEvent event) {
      if (event.eventType != 'quest_event' || event.gameDay != firstQuestDay) {
        return false;
      }
      final Object? details = event.details;
      return details is SeasonQuestDetails && details.status == 'completed';
    });
    addFirstHighlight(
      gameDay: firstQuestDay,
      eventIndex: index,
      highlight: FirstQuestCompletedHighlight(
        gameDay: firstQuestDay,
        dayOfSeason: parseStardewDate(firstQuestDay)!.day,
      ),
    );
  }

  // 第一次触发红心事件（仅统计 heart_level_event >= 1 的事件）
  final String? firstHeartEventDay = firstDayInSeason(
    SeasonFirstMilestone.heartEvent,
  );
  if (firstHeartEventDay != null) {
    final int index = indexOfFirst(
      (SeasonEvent event) =>
          event.eventType == 'npc_heart_event' &&
          event.gameDay == firstHeartEventDay &&
          _highlightHeartEventNpcs(event).isNotEmpty,
    );
    if (index >= 0) {
      addFirstHighlight(
        gameDay: firstHeartEventDay,
        eventIndex: index,
        highlight: FirstHeartEventHighlight(
          gameDay: firstHeartEventDay,
          dayOfSeason: parseStardewDate(firstHeartEventDay)!.day,
          npcs: _highlightHeartEventNpcs(events[index]),
        ),
      );
    }
  }

  // 当季事件型亮点：技能升级、里程碑、特别订单完成、红心事件
  for (int index = 0; index < events.length; index++) {
    if (usedEventIndices.contains(index)) {
      continue;
    }
    final SeasonEvent event = events[index];
    final int dayOfSeason = event.date?.day ?? 0;
    final Object? details = event.details;
    switch (event.eventType) {
      case 'skill_level_up':
        final SeasonSkillDetails? skill = details is SeasonSkillDetails
            ? details
            : null;
        entries.add(
          _SeasonHighlightEntry(
            dayOfSeason: dayOfSeason,
            orderIndex: index,
            highlight: SeasonSkillLevelUpHighlight(
              gameDay: event.gameDay,
              dayOfSeason: dayOfSeason,
              skillName: _nonEmpty(skill?.skillName),
              levelAfter: skill?.levelAfter,
              professionName: _nonEmpty(skill?.professionName),
            ),
          ),
        );
      case 'milestone_event':
        final SeasonMilestoneDetails? milestone =
            details is SeasonMilestoneDetails ? details : null;
        entries.add(
          _SeasonHighlightEntry(
            dayOfSeason: dayOfSeason,
            orderIndex: index,
            highlight: SeasonMilestoneHighlight(
              gameDay: event.gameDay,
              dayOfSeason: dayOfSeason,
              bundleName: _nonEmpty(milestone?.bundleName),
              areaName: _nonEmpty(milestone?.areaName),
              projectName: _nonEmpty(milestone?.projectName),
            ),
          ),
        );
      case 'quest_event':
        if (details is SeasonQuestDetails &&
            details.status == 'completed' &&
            (event.category == 'special_order' ||
                details.questId.startsWith('special_order_'))) {
          entries.add(
            _SeasonHighlightEntry(
              dayOfSeason: dayOfSeason,
              orderIndex: index,
              highlight: SeasonSpecialOrderHighlight(
                gameDay: event.gameDay,
                dayOfSeason: dayOfSeason,
                questName: _nonEmpty(details.questName),
              ),
            ),
          );
        }
      case 'npc_heart_event':
        final List<SeasonHeartEventNpc> npcs = _highlightHeartEventNpcs(event);
        if (npcs.isNotEmpty) {
          entries.add(
            _SeasonHighlightEntry(
              dayOfSeason: dayOfSeason,
              orderIndex: index,
              highlight: SeasonHeartEventHighlight(
                gameDay: event.gameDay,
                dayOfSeason: dayOfSeason,
                npcs: npcs,
              ),
            ),
          );
        }
    }
  }

  entries.sort((_SeasonHighlightEntry a, _SeasonHighlightEntry b) {
    final int byDay = a.dayOfSeason.compareTo(b.dayOfSeason);
    return byDay != 0 ? byDay : a.orderIndex.compareTo(b.orderIndex);
  });
  return entries
      .map((_SeasonHighlightEntry entry) => entry.highlight)
      .toList(growable: false);
}

List<SeasonHeartEventNpc> _highlightHeartEventNpcs(SeasonEvent event) {
  final Object? details = event.details;
  if (details is! SeasonHeartEventDetails) {
    return const <SeasonHeartEventNpc>[];
  }
  return details.npcs
      .where(
        (SeasonHeartEventNpc npc) =>
            npc.heartLevel >= 1 && npc.npcName.trim().isNotEmpty,
      )
      .map(
        (SeasonHeartEventNpc npc) => SeasonHeartEventNpc(
          npcName: npc.npcName.trim(),
          heartLevel: npc.heartLevel,
        ),
      )
      .toList(growable: false);
}

String? _nonEmpty(String? value) {
  final String? trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

class _SeasonHighlightEntry {
  const _SeasonHighlightEntry({
    required this.highlight,
    required this.dayOfSeason,
    required this.orderIndex,
  });

  final SeasonHighlight highlight;
  final int dayOfSeason;
  final int orderIndex;
}
