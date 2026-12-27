import 'package:intl/intl.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_activity_category.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_activity_features.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event_details.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_highlight.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_memory_report.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_timeline_node.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 每日概览文案（活动概述、活动细节、重要时刻）。
class DailyOverviewCopy {
  const DailyOverviewCopy({
    required this.activity,
    required this.details,
    required this.highlights,
  });

  final String activity;
  final List<String> details;
  final List<String> highlights;
}

/// 时间轴节点文案。
class DailyTimelineNodeCopy {
  const DailyTimelineNodeCopy({
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
  });

  final String title;
  final String description;
  final String startTime;
  final String endTime;

  bool get hasTimeRange => startTime != endTime;
}

/// 每日记忆文案层：只负责将规则引擎的结构化结果渲染为本地化文本，
/// 不参与数据库查询或规则判断。
class DailyMemoryCopy {
  const DailyMemoryCopy(this.l10n);

  final AppLocalizations l10n;

  /// 格式化金币数字（带千分位）。
  String formatGold(int amount) {
    return NumberFormat.decimalPattern(l10n.localeName).format(amount);
  }

  /// 带货币单位的金币文案。
  String goldText(int amount) => l10n.dailyMemoryGoldAmount(formatGold(amount));

  /// 渲染每日概览的三段文案。
  DailyOverviewCopy buildOverview(DailyMemoryReport report) {
    final List<String> details = _buildDetails(report.features);
    final List<String> highlights = report.highlights
        .map(_highlightText)
        .toList(growable: false);
    return DailyOverviewCopy(
      activity: _buildActivityOverview(report.features),
      details: details.isEmpty ? <String>[l10n.dailyMemoryNoDetails] : details,
      highlights: highlights.isEmpty
          ? <String>[l10n.dailyMemoryNoHighlights]
          : highlights,
    );
  }

  /// 渲染单个时间轴节点的标题、描述与时间范围。
  DailyTimelineNodeCopy buildTimelineNode(DailyTimelineNode node) {
    return DailyTimelineNodeCopy(
      title: _timelineTitle(node.group),
      description: _timelineDescription(node),
      startTime: node.startTime,
      endTime: node.endTime,
    );
  }

  String _buildActivityOverview(DailyActivityFeatures features) {
    final DailyActivityCategory? primary = features.primaryActivity;
    if (primary == null) {
      return features.faintedCount > 0
          ? l10n.dailyMemoryRoughDayOverview
          : l10n.dailyMemoryQuietDayOverview;
    }
    final DailyActivityCategory? secondary = features.secondaryActivity;
    if (secondary != null) {
      return l10n.dailyMemoryOverviewDual(
        _overviewPhrase(primary),
        _secondaryPhrase(secondary),
      );
    }
    return l10n.dailyMemoryOverviewSingle(_overviewPhrase(primary));
  }

  String _overviewPhrase(DailyActivityCategory category) {
    return switch (category) {
      DailyActivityCategory.farming => l10n.activityOverviewFarming,
      DailyActivityCategory.mining => l10n.activityOverviewMining,
      DailyActivityCategory.social => l10n.activityOverviewSocial,
      DailyActivityCategory.commerce => l10n.activityOverviewCommerce,
      DailyActivityCategory.exploration => l10n.activityOverviewExploration,
      DailyActivityCategory.growth => l10n.activityOverviewGrowth,
      DailyActivityCategory.crafting => l10n.activityOverviewCrafting,
      DailyActivityCategory.leisure => l10n.activityOverviewLeisure,
    };
  }

  String _secondaryPhrase(DailyActivityCategory category) {
    return switch (category) {
      DailyActivityCategory.farming => l10n.activitySecondaryFarming,
      DailyActivityCategory.mining => l10n.activitySecondaryMining,
      DailyActivityCategory.social => l10n.activitySecondarySocial,
      DailyActivityCategory.commerce => l10n.activitySecondaryCommerce,
      DailyActivityCategory.exploration => l10n.activitySecondaryExploration,
      DailyActivityCategory.growth => l10n.activitySecondaryGrowth,
      DailyActivityCategory.crafting => l10n.activitySecondaryCrafting,
      DailyActivityCategory.leisure => l10n.activitySecondaryLeisure,
    };
  }

  List<String> _buildDetails(DailyActivityFeatures features) {
    final List<String> details = <String>[];
    for (final DailyActivityCategory category in features.rankedActivities.take(
      3,
    )) {
      final String? text = _detailForCategory(category, features);
      if (text != null && text.isNotEmpty) {
        details.add(text);
      }
    }
    return details;
  }

  String? _detailForCategory(
    DailyActivityCategory category,
    DailyActivityFeatures f,
  ) {
    switch (category) {
      case DailyActivityCategory.farming:
        final List<String> clauses = <String>[
          if (f.plantingCount > 0)
            l10n.dailyMemoryFarmingPlantingClause(f.plantingCount),
          if (f.tillageCount > 0)
            l10n.dailyMemoryFarmingTillageClause(f.tillageCount),
          if (f.wateringCount > 0)
            l10n.dailyMemoryFarmingWateringClause(f.wateringCount),
          if (f.fertilizingCount > 0)
            l10n.dailyMemoryFarmingFertilizingClause(f.fertilizingCount),
          if (f.harvestCount > 0)
            l10n.dailyMemoryFarmingHarvestClause(f.harvestCount),
          if (f.animalCareCount > 0)
            l10n.dailyMemoryFarmingAnimalClause(f.animalCareCount),
          if (f.treeChoppedCount > 0)
            l10n.dailyMemoryFarmingTreeClause(f.treeChoppedCount),
          if (f.artisanGoodsCount > 0)
            l10n.dailyMemoryFarmingArtisanClause(f.artisanGoodsCount),
        ];
        return clauses.isEmpty ? null : _sentence(clauses);

      case DailyActivityCategory.mining:
        final List<String> clauses = <String>[
          if (f.oreMinedCount > 0)
            l10n.dailyMemoryMiningOreClause(f.oreMinedCount),
          if (f.monsterDefeatedCount > 0)
            l10n.dailyMemoryMiningMonsterClause(f.monsterDefeatedCount),
          if (f.bombCount > 0) l10n.dailyMemoryMiningBombClause(f.bombCount),
        ];
        return clauses.isEmpty ? null : _sentence(clauses);

      case DailyActivityCategory.social:
        final int socialEvents = f.dialogueCount + f.giftCount;
        String? base;
        if (f.interactedNpcNames.isNotEmpty) {
          final int npcCount = f.interactedNpcNames.length;
          base = f.giftCount > 0
              ? l10n.dailyMemoryDetailSocialWithGifts(npcCount, f.giftCount)
              : l10n.dailyMemoryDetailSocial(npcCount);
        } else if (socialEvents > 0) {
          base = l10n.dailyMemoryDetailSocialFallback(socialEvents);
        }
        final String? heartText = f.heartEventCount > 0
            ? l10n.dailyMemoryDetailHeartEvent(f.heartEventCount)
            : null;
        final String? phoneText = f.phoneCallCount > 0
            ? l10n.dailyMemoryDetailPhoneCall(f.phoneCallCount)
            : null;
        return <String?>[base, heartText, phoneText].whereType<String>().join();

      case DailyActivityCategory.commerce:
        final List<String> clauses = <String>[
          if (f.purchaseCount > 0)
            l10n.dailyMemoryCommercePurchaseClause(
              f.purchaseCount,
              formatGold(f.spentGold),
            ),
          if (f.saleCount > 0)
            l10n.dailyMemoryCommerceSaleClause(
              f.saleCount,
              formatGold(f.saleGold),
            ),
        ];
        return clauses.isEmpty ? null : _sentence(clauses);

      case DailyActivityCategory.exploration:
        final List<String> clauses = _explorationClauses(
          forageCount: f.forageCount,
          fishAttemptCount: f.fishAttemptCount,
          fishSuccessCount: f.fishSuccessCount,
          fishCaughtQuantity: f.fishCaughtQuantity,
          digCount: f.digCount,
          trashSearchCount: f.trashSearchCount,
        );
        return clauses.isEmpty ? null : _sentence(clauses);

      case DailyActivityCategory.growth:
        final List<String> clauses = <String>[
          if (f.skillUpCount > 0)
            l10n.dailyMemoryGrowthSkillClause(f.skillUpCount),
          if (f.questCompletedCount > 0)
            l10n.dailyMemoryGrowthQuestClause(f.questCompletedCount),
          if (f.questFailedCount > 0)
            l10n.dailyMemoryGrowthQuestFailedClause(f.questFailedCount),
          if (f.museumDonationCount > 0)
            l10n.dailyMemoryGrowthMuseumClause(f.museumDonationCount),
          if (f.milestoneCount > 0)
            l10n.dailyMemoryGrowthMilestoneClause(f.milestoneCount),
        ];
        return clauses.isEmpty ? null : _sentence(clauses);

      case DailyActivityCategory.crafting:
        final List<String> clauses = <String>[
          if (f.craftedCount > 0)
            l10n.dailyMemoryCraftingCraftClause(f.craftedCount),
          if (f.cookedCount > 0) l10n.dailyMemoryCookingClause(f.cookedCount),
        ];
        return clauses.isEmpty ? null : _sentence(clauses);

      case DailyActivityCategory.leisure:
        final List<String> clauses = <String>[
          if (f.outfitChangeCount > 0)
            l10n.dailyMemoryLeisureOutfitClause(f.outfitChangeCount),
          if (f.tvWatchedCount > 0)
            l10n.dailyMemoryLeisureTvClause(f.tvWatchedCount),
          if (f.homeDecorationCount > 0)
            l10n.dailyMemoryLeisureHomeDecorationClause(f.homeDecorationCount),
          if (f.calendarViewedCount > 0)
            l10n.dailyMemoryLeisureCalendarClause(f.calendarViewedCount),
        ];
        return clauses.isEmpty ? null : _sentence(clauses);
    }
  }

  String _timelineTitle(TimelineGroup group) {
    return switch (group) {
      TimelineGroup.farmCare => l10n.timelineGroupFarmCare,
      TimelineGroup.planting => l10n.timelineGroupPlanting,
      TimelineGroup.harvesting => l10n.timelineGroupHarvesting,
      TimelineGroup.woodcutting => l10n.timelineGroupWoodcutting,
      TimelineGroup.animalCare => l10n.timelineGroupAnimalCare,
      TimelineGroup.artisanGoods => l10n.timelineGroupArtisanGoods,
      TimelineGroup.mining => l10n.timelineGroupMining,
      TimelineGroup.villagerTalk => l10n.timelineGroupVillagerTalk,
      TimelineGroup.heartEvent => l10n.timelineGroupHeartEvent,
      TimelineGroup.outfitChange => l10n.timelineGroupOutfitChange,
      TimelineGroup.tvWatching => l10n.timelineGroupTvWatching,
      TimelineGroup.homeDecoration => l10n.timelineGroupHomeDecoration,
      TimelineGroup.phoneCall => l10n.timelineGroupPhoneCall,
      TimelineGroup.calendarViewing => l10n.timelineGroupCalendarViewing,
      TimelineGroup.shopping => l10n.timelineGroupShopping,
      TimelineGroup.selling => l10n.timelineGroupSelling,
      TimelineGroup.exploration => l10n.timelineGroupExploration,
      TimelineGroup.crafting => l10n.timelineGroupCrafting,
      TimelineGroup.cooking => l10n.timelineGroupCooking,
      TimelineGroup.donation => l10n.timelineGroupDonation,
      TimelineGroup.quest => l10n.timelineGroupQuest,
      TimelineGroup.milestone => l10n.timelineGroupMilestone,
      TimelineGroup.skillLevelUp => l10n.timelineGroupSkillLevelUp,
      TimelineGroup.fainted => l10n.timelineGroupFainted,
      TimelineGroup.other => l10n.timelineGroupOther,
    };
  }

  String _timelineDescription(DailyTimelineNode node) {
    final List<DailyEvent> events = node.events;
    switch (node.group) {
      case TimelineGroup.farmCare:
        final int tillage = _countWhere(
          events,
          (DailyEvent e) =>
              e.eventType == 'hoe_digging' && e.category == 'tillage',
        );
        final int watering = _countType(events, 'crop_watering');
        final int fertilizing = _countType(events, 'crop_fertilizing');
        return _sentence(<String>[
          if (tillage > 0) l10n.dailyMemoryFarmingTillageClause(tillage),
          if (watering > 0) l10n.dailyMemoryFarmingWateringClause(watering),
          if (fertilizing > 0)
            l10n.dailyMemoryFarmingFertilizingClause(fertilizing),
        ]);

      case TimelineGroup.planting:
        return _sentence(<String>[
          l10n.dailyMemoryFarmingPlantingClause(events.length),
        ]);

      case TimelineGroup.harvesting:
        final int quantity = _sumItemQuantity(events);
        return quantity > 0
            ? _capitalizeFirst(
                l10n.dailyMemoryTimelineHarvestingWithQuantity(
                  events.length,
                  quantity,
                ),
              )
            : _sentence(<String>[
                l10n.dailyMemoryFarmingHarvestClause(events.length),
              ]);

      case TimelineGroup.woodcutting:
        final int quantity = _sumDrops(events);
        return quantity > 0
            ? _capitalizeFirst(
                l10n.dailyMemoryTimelineWoodcutting(events.length, quantity),
              )
            : _sentence(<String>[
                l10n.dailyMemoryFarmingTreeClause(events.length),
              ]);

      case TimelineGroup.animalCare:
        final int petted = _countType(events, 'animal_petted');
        final int produce = _countType(events, 'animal_produce_collected');
        return _sentence(<String>[
          if (petted > 0) l10n.dailyMemoryTimelineAnimalPettedClause(petted),
          if (produce > 0) l10n.dailyMemoryTimelineAnimalProduceClause(produce),
        ]);

      case TimelineGroup.artisanGoods:
        final int quantity = _sumItemQuantity(events);
        return quantity > 0
            ? _capitalizeFirst(
                l10n.dailyMemoryTimelineArtisanGoods(events.length, quantity),
              )
            : _sentence(<String>[
                l10n.dailyMemoryFarmingArtisanClause(events.length),
              ]);

      case TimelineGroup.mining:
        return _sentence(<String>[
          if (_countType(events, 'ore_mined') case final int count
              when count > 0)
            l10n.dailyMemoryMiningOreClause(count),
          if (_countType(events, 'monster_defeated') case final int count
              when count > 0)
            l10n.dailyMemoryMiningMonsterClause(count),
          if (_countType(events, 'bomb_exploded') case final int count
              when count > 0)
            l10n.dailyMemoryMiningBombClause(count),
        ]);

      case TimelineGroup.villagerTalk:
        final Set<String> names = <String>{};
        for (final DailyEvent event in events) {
          final DailyEventDetails? details = event.details;
          if (details is NpcDialogueDetails) {
            final String trimmed = details.npcName.trim();
            if (trimmed.isNotEmpty) names.add(trimmed);
          } else if (details is NpcGiftDetails) {
            final String trimmed = details.npcName.trim();
            if (trimmed.isNotEmpty) names.add(trimmed);
          }
        }
        final int dialogueCount = _countType(events, 'npc_dialogue');
        final int giftCount = _countType(events, 'npc_gift');
        if (names.isNotEmpty) {
          return _capitalizeFirst(
            giftCount > 0
                ? l10n.dailyMemoryTimelineSocialWithGifts(
                    names.length,
                    giftCount,
                  )
                : l10n.dailyMemoryTimelineSocial(names.length),
          );
        }
        return _capitalizeFirst(
          l10n.dailyMemoryTimelineSocialFallback(dialogueCount + giftCount),
        );

      case TimelineGroup.heartEvent:
        final List<NpcHeartEventNpc> npcs = <NpcHeartEventNpc>[];
        for (final DailyEvent event in events) {
          final DailyEventDetails? details = event.details;
          if (details is NpcHeartEventDetails) {
            npcs.addAll(details.npcs);
          }
        }
        return _heartEventText(
          npcs,
          fallbackCount: events.length,
          sentence: true,
        );

      case TimelineGroup.outfitChange:
        return _sentence(<String>[
          l10n.dailyMemoryLeisureOutfitClause(events.length),
        ]);

      case TimelineGroup.tvWatching:
        return _tvWatchingDescription(events);

      case TimelineGroup.homeDecoration:
        return _homeDecorationDescription(events);

      case TimelineGroup.phoneCall:
        return _phoneCallDescription(events);

      case TimelineGroup.calendarViewing:
        return _sentence(<String>[
          l10n.dailyMemoryLeisureCalendarClause(events.length),
        ]);

      case TimelineGroup.shopping:
        final int gold = _sumItemFlowGold(events);
        return _capitalizeFirst(
          l10n.dailyMemoryTimelineShopping(events.length, formatGold(gold)),
        );

      case TimelineGroup.selling:
        final int gold = _sumItemFlowGold(events);
        return _capitalizeFirst(
          l10n.dailyMemoryTimelineSelling(events.length, formatGold(gold)),
        );

      case TimelineGroup.exploration:
        return _sentence(_explorationClausesFromEvents(events));

      case TimelineGroup.crafting:
        final int quantity = _sumItemQuantity(events);
        return quantity > 0
            ? _capitalizeFirst(
                l10n.dailyMemoryTimelineCrafting(events.length, quantity),
              )
            : _sentence(<String>[
                l10n.dailyMemoryCraftingCraftClause(events.length),
              ]);

      case TimelineGroup.cooking:
        final int quantity = _sumItemQuantity(events);
        return quantity > 0
            ? _capitalizeFirst(
                l10n.dailyMemoryTimelineCooking(events.length, quantity),
              )
            : _sentence(<String>[l10n.dailyMemoryCookingClause(events.length)]);

      case TimelineGroup.donation:
        final List<String> names = <String>[];
        for (final DailyEvent event in events) {
          final DailyEventDetails? details = event.details;
          if (details is MuseumDonationDetails) {
            final String trimmed = details.itemName.trim();
            if (trimmed.isNotEmpty) names.add(trimmed);
          }
        }
        if (names.isNotEmpty) {
          return _capitalizeFirst(
            l10n.dailyMemoryTimelineDonationWithItems(
              names.join(l10n.dailyMemoryClauseSeparator),
            ),
          );
        }
        return _capitalizeFirst(
          l10n.dailyMemoryTimelineDonation(events.length),
        );

      case TimelineGroup.quest:
        int completed = 0;
        int failed = 0;
        for (final DailyEvent event in events) {
          final DailyEventDetails? details = event.details;
          if (details is! QuestDetails) continue;
          if (details.status == 'completed') {
            completed++;
          } else if (details.status == 'failed') {
            failed++;
          }
        }
        final List<String> clauses = <String>[
          if (completed > 0) l10n.dailyMemoryGrowthQuestClause(completed),
          if (failed > 0) l10n.dailyMemoryGrowthQuestFailedClause(failed),
        ];
        if (clauses.isEmpty) {
          return _capitalizeFirst(
            l10n.dailyMemoryTimelineQuestFallback(events.length),
          );
        }
        return _sentence(clauses);

      case TimelineGroup.milestone:
        final List<String> names = <String>[];
        for (final DailyEvent event in events) {
          final DailyEventDetails? details = event.details;
          if (details is MilestoneDetails) {
            final String? name = _firstNonEmpty(<String?>[
              details.bundleName,
              details.areaName,
              details.projectName,
            ]);
            if (name != null) names.add(name);
          }
        }
        if (names.isNotEmpty) {
          return _capitalizeFirst(
            l10n.dailyMemoryTimelineMilestoneWithNames(
              names.join(l10n.dailyMemoryClauseSeparator),
            ),
          );
        }
        return _capitalizeFirst(
          l10n.dailyMemoryTimelineMilestone(events.length),
        );

      case TimelineGroup.skillLevelUp:
        final List<String> fragments = <String>[];
        for (final DailyEvent event in events) {
          final DailyEventDetails? details = event.details;
          if (details is SkillLevelUpDetails) {
            final String skill = details.skillName.trim();
            if (skill.isNotEmpty) {
              fragments.add(
                l10n.dailyMemoryTimelineSkillUp(skill, details.levelAfter),
              );
            }
          }
        }
        if (fragments.isEmpty) {
          return _capitalizeFirst(
            l10n.dailyMemoryTimelineSkillUpFallback(events.length),
          );
        }
        return _sentence(fragments);

      case TimelineGroup.fainted:
        return _sentence(
          events
              .map(
                (DailyEvent event) =>
                    _faintedText(event.category, event.details),
              )
              .toList(growable: false),
        );

      case TimelineGroup.other:
        return _capitalizeFirst(l10n.dailyMemoryTimelineOther(events.length));
    }
  }

  List<String> _explorationClausesFromEvents(List<DailyEvent> events) {
    final List<DailyEvent> fishEvents = events
        .where((DailyEvent e) => e.eventType == 'fish_caught')
        .toList(growable: false);
    int fishCaughtQuantity = 0;
    int fishSuccessCount = 0;
    for (final DailyEvent event in fishEvents) {
      if (event.category == 'success') {
        fishSuccessCount++;
        final DailyEventDetails? details = event.details;
        if (details is FishCaughtDetails) {
          fishCaughtQuantity += details.quantity;
        }
      }
    }
    return _explorationClauses(
      forageCount: _countType(events, 'forage_collected'),
      fishAttemptCount: fishEvents.length,
      fishSuccessCount: fishSuccessCount,
      fishCaughtQuantity: fishCaughtQuantity,
      digCount: _countWhere(
        events,
        (DailyEvent e) =>
            e.eventType == 'hoe_digging' && e.category != 'tillage',
      ),
      trashSearchCount: _countType(events, 'trash_can_search'),
    );
  }

  List<String> _explorationClauses({
    required int forageCount,
    required int fishAttemptCount,
    required int fishSuccessCount,
    required int fishCaughtQuantity,
    required int digCount,
    required int trashSearchCount,
  }) {
    final int caught = fishCaughtQuantity > 0
        ? fishCaughtQuantity
        : fishSuccessCount;
    return <String>[
      if (forageCount > 0) l10n.dailyMemoryExplorationForageClause(forageCount),
      if (caught > 0)
        l10n.dailyMemoryExplorationFishingClause(caught)
      else if (fishAttemptCount > 0)
        l10n.dailyMemoryExplorationFishingAttemptClause(fishAttemptCount),
      if (digCount > 0) l10n.dailyMemoryExplorationDigClause(digCount),
      if (trashSearchCount > 0)
        l10n.dailyMemoryExplorationTrashClause(trashSearchCount),
    ];
  }

  String _highlightText(DailyHighlight highlight) {
    return switch (highlight) {
      MilestoneHighlight() => _milestoneText(highlight),
      SkillLevelUpHighlight() => _skillText(highlight),
      QuestCompletedHighlight() => _questText(highlight),
      MuseumDonationHighlight() => _museumText(highlight),
      PerfectFishHighlight() => _perfectFishText(highlight),
      FriendshipHeartHighlight() => l10n.dailyMemoryHighlightFriendship(
        highlight.npcName,
        highlight.heartsAfter,
      ),
      FaintedHighlight() => _faintedText(
        highlight.category,
        PlayerFaintedDetails(
          monsterName: highlight.monsterName,
          floorLevel: highlight.floorLevel,
        ),
      ),
      HeartEventHighlight() => _heartEventText(
        highlight.npcs,
        fallbackCount: 1,
      ),
    };
  }

  String _heartEventText(
    List<NpcHeartEventNpc> npcs, {
    required int fallbackCount,
    bool sentence = false,
  }) {
    final List<NpcHeartEventNpc> valid = npcs
        .map(
          (NpcHeartEventNpc npc) => NpcHeartEventNpc(
            npcName: npc.npcName.trim(),
            heartLevel: npc.heartLevel,
          ),
        )
        .where((NpcHeartEventNpc npc) => npc.npcName.isNotEmpty)
        .toList(growable: false);
    if (valid.isEmpty) {
      final String fallback = l10n.heartEventFallback(fallbackCount);
      return sentence ? _sentence(<String>[fallback]) : fallback;
    }
    final String text;
    if (valid.length == 1 && valid.first.heartLevel >= 1) {
      text = l10n.heartEventSingle(valid.first.npcName, valid.first.heartLevel);
    } else {
      final String names = valid
          .map(
            (NpcHeartEventNpc npc) =>
                l10n.heartEventNpcLabel(npc.npcName, npc.heartLevel),
          )
          .join(l10n.dailyMemoryClauseSeparator);
      text = l10n.heartEventMulti(names);
    }
    return sentence
        ? _capitalizeFirst('$text${l10n.dailyMemoryClauseTerminator}')
        : _capitalizeFirst(text);
  }

  String _tvWatchingDescription(List<DailyEvent> events) {
    final Set<String> programs = <String>{};
    for (final DailyEvent event in events) {
      final DailyEventDetails? details = event.details;
      if (details is TvWatchedDetails) {
        final String name = _tvProgramName(details);
        if (name.isNotEmpty) {
          programs.add(name);
        }
      }
    }
    if (programs.isEmpty) {
      return _sentence(<String>[
        l10n.dailyMemoryLeisureTvClause(events.length),
      ]);
    }
    final String text = l10n.dailyMemoryTimelineTvWithPrograms(
      events.length,
      programs.join(l10n.dailyMemoryClauseSeparator),
    );
    return _capitalizeFirst('$text${l10n.dailyMemoryClauseTerminator}');
  }

  String _homeDecorationDescription(List<DailyEvent> events) {
    final Set<String> items = <String>{};
    for (final DailyEvent event in events) {
      final DailyEventDetails? details = event.details;
      if (details is HomeDecorationDetails) {
        final String name = details.itemName.trim();
        if (name.isNotEmpty) {
          items.add(name);
        }
      }
    }
    if (items.isEmpty) {
      return _sentence(<String>[
        l10n.dailyMemoryLeisureHomeDecorationClause(events.length),
      ]);
    }
    final String text = l10n.dailyMemoryTimelineHomeDecorationWithItems(
      events.length,
      items.join(l10n.dailyMemoryClauseSeparator),
    );
    return _capitalizeFirst('$text${l10n.dailyMemoryClauseTerminator}');
  }

  String _phoneCallDescription(List<DailyEvent> events) {
    final List<String> fragments = <String>[];
    for (final DailyEvent event in events) {
      final DailyEventDetails? details = event.details;
      if (details is! PhoneCallDetails) {
        continue;
      }
      final String action = _phoneActionName(details);
      if (action.isEmpty) {
        continue;
      }
      final String npc = details.npcName?.trim() ?? '';
      final bool outgoing = event.category == 'outgoing';
      final String fragment;
      if (outgoing) {
        fragment = npc.isEmpty
            ? l10n.dailyMemoryPhoneCallOutgoing(action)
            : l10n.dailyMemoryPhoneCallOutgoingNpc(npc, action);
      } else {
        fragment = npc.isEmpty
            ? l10n.dailyMemoryPhoneCallIncoming(action)
            : l10n.dailyMemoryPhoneCallIncomingNpc(npc, action);
      }
      fragments.add(fragment);
    }
    if (fragments.isEmpty) {
      return _capitalizeFirst(l10n.dailyMemoryDetailPhoneCall(events.length));
    }
    final String text;
    if (fragments.length == 1 && events.length == 1) {
      text = fragments.first;
    } else {
      text = l10n.dailyMemoryPhoneCallSummary(
        events.length,
        fragments.join(l10n.dailyMemoryPhoneCallDetailSeparator),
      );
    }
    return _capitalizeFirst('$text${l10n.dailyMemoryClauseTerminator}');
  }

  String _tvProgramName(TvWatchedDetails details) {
    final String? localized = switch (details.programId) {
      'weather' => l10n.tvProgramWeather,
      'fortune' => l10n.tvProgramFortune,
      'livin_off_the_land' => l10n.tvProgramLivinOffTheLand,
      'queen_of_sauce' => l10n.tvProgramQueenOfSauce,
      'fishing' => l10n.tvProgramFishing,
      'cursed_doll' => l10n.tvProgramCursedDoll,
      'green_rain' => l10n.tvProgramGreenRain,
      _ => null,
    };
    if (localized != null) {
      return localized;
    }
    final String fallback = details.programName.trim();
    return fallback.isEmpty ? details.programId.trim() : fallback;
  }

  String _phoneActionName(PhoneCallDetails details) {
    final String? localized = switch (details.actionId) {
      'Carpenter_ShopStock' ||
      'SeedShop_CheckSeedStock' => l10n.phoneActionCheckShopStock,
      'Carpenter_HouseCost' => l10n.phoneActionHouseUpgradeCost,
      'Carpenter_BuildingCost' => l10n.phoneActionBuildingUpgradeCost,
      'Blacksmith_UpgradeCost' => l10n.phoneActionToolUpgradeCost,
      'AnimalShop_CheckAnimalPrices' => l10n.phoneActionAnimalPrices,
      'Saloon' => l10n.phoneActionSaloon,
      'AdventureGuild' => l10n.phoneActionAdventureGuild,
      '0' => l10n.phoneActionIncoming0,
      '1' => l10n.phoneActionIncoming1,
      '2' => l10n.phoneActionIncoming2,
      '3' => l10n.phoneActionIncoming3,
      '4' => l10n.phoneActionIncoming4,
      '5' => l10n.phoneActionIncoming5,
      '6' => l10n.phoneActionIncoming6,
      '7' => l10n.phoneActionIncoming7,
      _ => null,
    };
    if (localized != null) {
      return localized;
    }
    final String fallback = details.actionName.trim();
    return fallback.isEmpty ? details.actionId.trim() : fallback;
  }

  String _milestoneText(MilestoneHighlight highlight) {
    final String? bundle = _nonEmpty(highlight.bundleName);
    if (bundle != null) {
      return l10n.dailyMemoryHighlightMilestoneBundle(bundle);
    }
    final String? area = _nonEmpty(highlight.areaName);
    if (area != null) {
      return l10n.dailyMemoryHighlightMilestoneArea(area);
    }
    final String? project = _nonEmpty(highlight.projectName);
    if (project != null) {
      return l10n.dailyMemoryHighlightMilestoneProject(project);
    }
    return l10n.dailyMemoryHighlightMilestone;
  }

  String _skillText(SkillLevelUpHighlight highlight) {
    final String? skill = _nonEmpty(highlight.skillName);
    final int? level = highlight.levelAfter;
    if (skill == null || level == null) {
      return l10n.dailyMemoryHighlightSkillFallback;
    }
    final String? profession = _nonEmpty(highlight.professionName);
    if (profession != null) {
      return l10n.dailyMemoryHighlightSkillWithProfession(
        skill,
        level,
        profession,
      );
    }
    return l10n.dailyMemoryHighlightSkill(skill, level);
  }

  String _questText(QuestCompletedHighlight highlight) {
    final String? name = _nonEmpty(highlight.questName);
    if (name == null) {
      return l10n.dailyMemoryHighlightQuestFallback;
    }
    return highlight.isSpecialOrder
        ? l10n.dailyMemoryHighlightSpecialOrder(name)
        : l10n.dailyMemoryHighlightQuest(name);
  }

  String _museumText(MuseumDonationHighlight highlight) {
    final String? item = _nonEmpty(highlight.itemName);
    return item == null
        ? l10n.dailyMemoryHighlightMuseumFallback
        : l10n.dailyMemoryHighlightMuseum(item);
  }

  String _perfectFishText(PerfectFishHighlight highlight) {
    final String? item = _nonEmpty(highlight.itemName);
    return item == null
        ? l10n.dailyMemoryHighlightPerfectFishFallback
        : l10n.dailyMemoryHighlightPerfectFish(item);
  }

  String _faintedText(String category, DailyEventDetails? details) {
    final PlayerFaintedDetails? fainted = details is PlayerFaintedDetails
        ? details
        : null;
    final String? monster = _nonEmpty(fainted?.monsterName);
    final int? floor = fainted?.floorLevel;
    if (monster != null && floor != null) {
      return l10n.dailyMemoryHighlightFaintedMine(floor, monster);
    }
    if (monster != null) {
      return l10n.dailyMemoryHighlightFaintedMonster(monster);
    }
    return switch (category) {
      'exhausted' => l10n.dailyMemoryHighlightFaintedExhausted,
      'late_night' => l10n.dailyMemoryHighlightFaintedLateNight,
      _ => l10n.dailyMemoryHighlightFainted,
    };
  }

  String _sentence(List<String> clauses) {
    final String joined = clauses.join(l10n.dailyMemoryClauseSeparator);
    return _capitalizeFirst('$joined${l10n.dailyMemoryClauseTerminator}');
  }
}

int _countType(List<DailyEvent> events, String eventType) {
  return _countWhere(events, (DailyEvent e) => e.eventType == eventType);
}

int _countWhere(List<DailyEvent> events, bool Function(DailyEvent) test) {
  int count = 0;
  for (final DailyEvent event in events) {
    if (test(event)) count++;
  }
  return count;
}

int _sumItemQuantity(List<DailyEvent> events) {
  int total = 0;
  for (final DailyEvent event in events) {
    final DailyEventDetails? details = event.details;
    if (details is ItemQuantityDetails) {
      total += details.quantity;
    }
  }
  return total;
}

int _sumDrops(List<DailyEvent> events) {
  int total = 0;
  for (final DailyEvent event in events) {
    final DailyEventDetails? details = event.details;
    if (details is DropsDetails) {
      for (final ItemStack stack in details.drops) {
        total += stack.quantity;
      }
    }
  }
  return total;
}

int _sumItemFlowGold(List<DailyEvent> events) {
  int total = 0;
  for (final DailyEvent event in events) {
    final DailyEventDetails? details = event.details;
    if (details is ItemFlowDetails) {
      total += details.totalPrice;
    }
  }
  return total;
}

String? _nonEmpty(String? value) {
  final String? trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

String? _firstNonEmpty(List<String?> values) {
  for (final String? value in values) {
    final String? trimmed = _nonEmpty(value);
    if (trimmed != null) return trimmed;
  }
  return null;
}

String _capitalizeFirst(String text) {
  if (text.isEmpty) {
    return text;
  }
  return '${text[0].toUpperCase()}${text.substring(1)}';
}
