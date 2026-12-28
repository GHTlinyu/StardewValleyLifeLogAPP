import 'package:intl/intl.dart';
import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_domain_stats.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event_details.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_highlight.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_memory_report.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_npc_review.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/utils/season_memory_localization.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 季节数据总览文案。
class SeasonOverviewCopy {
  const SeasonOverviewCopy({
    required this.activity,
    required this.changes,
    required this.impression,
  });

  final String activity;
  final List<String> changes;
  final String impression;
}

/// 生活领域下的单条指标。
class SeasonMetricCopy {
  const SeasonMetricCopy({required this.label, required this.value});

  final String label;
  final String value;
}

/// 「这个季节做了什么」中的单个生活领域卡片文案。
class SeasonDomainCopy {
  const SeasonDomainCopy({
    required this.domain,
    required this.title,
    required this.metrics,
    required this.emptyText,
  });

  final SeasonLifeDomain domain;
  final String title;
  final List<SeasonMetricCopy> metrics;
  final String emptyText;
}

/// 季节重要时刻文案。
class SeasonHighlightCopy {
  const SeasonHighlightCopy({required this.dateLabel, required this.text});

  final String dateLabel;
  final String text;
}

/// NPC 榜单条目文案。
class SeasonNpcRankCopy {
  const SeasonNpcRankCopy({
    required this.name,
    required this.changeText,
    this.npcId,
  });

  final String name;
  final String changeText;
  final String? npcId;
}

/// NPC 关系回顾文案。
class SeasonNpcReviewCopy {
  const SeasonNpcReviewCopy({
    required this.summary,
    required this.growthTitle,
    required this.growthEntries,
    required this.growthEmpty,
    required this.declineTitle,
    required this.declineEntries,
    required this.declineEmpty,
  });

  final String summary;
  final String growthTitle;
  final List<SeasonNpcRankCopy> growthEntries;
  final String growthEmpty;
  final String declineTitle;
  final List<SeasonNpcRankCopy> declineEntries;
  final String declineEmpty;
}

/// 季节回忆文案层：只负责将规则引擎的结构化结果渲染为本地化文本。
class SeasonMemoryCopy {
  const SeasonMemoryCopy(this.l10n);

  final AppLocalizations l10n;

  String formatGold(int amount) {
    return NumberFormat.decimalPattern(l10n.localeName).format(amount);
  }

  String formatSeason(StardewSeasonId season) {
    return l10n.seasonYearLabel(
      season.year,
      stardewSeasonLabel(l10n, season.season),
    );
  }

  String formatSeasonDay(StardewSeasonId season, int day) {
    return l10n.seasonDayLabel(stardewSeasonLabel(l10n, season.season), day);
  }

  SeasonOverviewCopy buildOverview(SeasonMemoryReport report) {
    final List<String> changes = _buildChanges(report);
    return SeasonOverviewCopy(
      activity: _buildActivityOverview(report),
      changes: changes.isEmpty ? <String>[l10n.seasonNoChanges] : changes,
      impression: report.highlights.isNotEmpty
          ? l10n.seasonImpressionWithHighlights(report.highlights.length)
          : l10n.seasonImpressionWithoutHighlights,
    );
  }

  List<SeasonDomainCopy> buildDomains(SeasonMemoryReport report) {
    return SeasonLifeDomain.values
        .map((SeasonLifeDomain domain) => _buildDomainCopy(domain, report))
        .toList(growable: false);
  }

  List<SeasonHighlightCopy> buildHighlights(SeasonMemoryReport report) {
    return report.highlights
        .map(
          (SeasonHighlight highlight) => SeasonHighlightCopy(
            dateLabel: formatSeasonDay(report.season, highlight.dayOfSeason),
            text: _highlightText(highlight),
          ),
        )
        .toList(growable: false);
  }

  SeasonNpcReviewCopy buildNpcReview(SeasonMemoryReport report) {
    final SeasonSocialStats social = report.social;
    final SeasonNpcReview review = report.npcReview;
    final int interactions = social.dialogueCount + social.giftCount;
    final String summary;
    if (interactions == 0) {
      summary = l10n.seasonNpcSummaryEmpty;
    } else if (review.interactedNpcCount > 0) {
      summary = l10n.seasonNpcSummary(
        review.interactedNpcCount,
        social.giftCount,
      );
    } else {
      summary = l10n.seasonNpcSummaryFallback(interactions, social.giftCount);
    }
    return SeasonNpcReviewCopy(
      summary: summary,
      growthTitle: l10n.seasonNpcGrowthTitle,
      growthEntries: review.topGrowth
          .map(
            (SeasonNpcStanding standing) => SeasonNpcRankCopy(
              name: standing.npcName,
              npcId: standing.npcId,
              changeText: l10n.seasonNpcPositiveChange(standing.netChange),
            ),
          )
          .toList(growable: false),
      growthEmpty: l10n.seasonNpcGrowthEmpty,
      declineTitle: l10n.seasonNpcDeclineTitle,
      declineEntries: review.declines
          .map(
            (SeasonNpcStanding standing) => SeasonNpcRankCopy(
              name: standing.npcName,
              npcId: standing.npcId,
              changeText: l10n.seasonNpcNegativeChange(-standing.netChange),
            ),
          )
          .toList(growable: false),
      declineEmpty: l10n.seasonNpcDeclineEmpty,
    );
  }

  String _buildActivityOverview(SeasonMemoryReport report) {
    final SeasonLifeDomain? primary = report.primaryDomain;
    if (primary == null) {
      return l10n.seasonOverviewQuiet;
    }
    final bool isFullSeason = report.recordedDayCount >= stardewDaysPerSeason;
    final String primaryLabel = _domainLabel(primary);
    final SeasonLifeDomain? secondary = report.secondaryDomain;
    if (secondary != null) {
      final String secondaryLabel = _domainLabel(secondary);
      return isFullSeason
          ? l10n.seasonOverviewDualFull(primaryLabel, secondaryLabel)
          : l10n.seasonOverviewDualPartial(
              report.recordedDayCount,
              primaryLabel,
              secondaryLabel,
            );
    }
    return isFullSeason
        ? l10n.seasonOverviewSingleFull(primaryLabel)
        : l10n.seasonOverviewSinglePartial(
            report.recordedDayCount,
            primaryLabel,
          );
  }

  List<String> _buildChanges(SeasonMemoryReport report) {
    final List<String> changes = <String>[];
    for (final SeasonLifeDomain domain in report.rankedDomains.take(3)) {
      final String? text = _changeSentence(domain, report);
      if (text != null && text.isNotEmpty) {
        changes.add(text);
      }
    }
    return changes;
  }

  String? _changeSentence(SeasonLifeDomain domain, SeasonMemoryReport report) {
    switch (domain) {
      case SeasonLifeDomain.farming:
        final SeasonFarmingStats f = report.farming;
        final List<String> clauses = <String>[
          if (f.plantingCount > 0)
            l10n.seasonValueTreePlantingClause(f.plantingCount),
          if (f.harvestCount > 0 && f.harvestItemQuantity > 0)
            l10n.seasonClauseHarvest(f.harvestCount, f.harvestItemQuantity),
          if (f.animalActivityCount > 0)
            l10n.seasonClauseAnimals(f.animalActivityCount),
        ];
        if (clauses.isEmpty) {
          return _sentence(<String>[
            l10n.seasonClauseFarmingGeneral(f.activityCount),
          ]);
        }
        return _sentence(clauses);

      case SeasonLifeDomain.mining:
        final SeasonMiningStats m = report.mining;
        final List<String> clauses = <String>[
          if (m.oreMinedCount > 0) l10n.seasonClauseOreMined(m.oreMinedCount),
          if (m.monsterDefeatedCount > 0)
            l10n.seasonClauseMonsters(m.monsterDefeatedCount),
          if (m.deepestMineFloor != null)
            l10n.seasonClauseMineDepth(m.deepestMineFloor!),
          if (m.bombCount > 0) l10n.seasonClauseBombs(m.bombCount),
        ];
        if (clauses.isEmpty) {
          return _sentence(<String>[
            l10n.seasonClauseMiningGeneral(m.activityCount),
          ]);
        }
        return _sentence(clauses);

      case SeasonLifeDomain.social:
        final SeasonSocialStats s = report.social;
        final SeasonNpcReview review = report.npcReview;
        final List<String> clauses = <String>[];
        if (review.interactedNpcCount > 0) {
          clauses.add(
            s.giftCount > 0
                ? l10n.seasonClauseSocialWithGifts(
                    review.interactedNpcCount,
                    s.giftCount,
                  )
                : l10n.seasonClauseSocial(review.interactedNpcCount),
          );
        } else if (s.dialogueCount + s.giftCount > 0) {
          clauses.add(
            l10n.seasonClauseSocialFallback(s.dialogueCount + s.giftCount),
          );
        }
        if (s.heartEventCount > 0) {
          clauses.add(l10n.seasonClauseHeartEvents(s.heartEventCount));
        }
        if (s.phoneCallCount > 0) {
          clauses.add(l10n.seasonClausePhoneCalls(s.phoneCallCount));
        }
        if (clauses.isEmpty) {
          return null;
        }
        return _sentence(clauses);

      case SeasonLifeDomain.economy:
        final SeasonEconomyStats e = report.economy;
        final List<String> clauses = <String>[
          if (e.purchaseCount > 0)
            l10n.seasonClausePurchases(
              e.purchaseCount,
              formatGold(e.spentGold),
            ),
          if (e.saleCount > 0)
            l10n.seasonClauseSales(e.saleCount, formatGold(e.saleGold)),
          if (e.netGold > 0)
            l10n.seasonClauseNetIncome(formatGold(e.netGold))
          else if (e.netGold < 0)
            l10n.seasonClauseNetExpense(formatGold(-e.netGold))
          else if (e.purchaseCount > 0 || e.saleCount > 0)
            l10n.seasonClauseNetBalanced,
        ];
        if (clauses.isEmpty) {
          return null;
        }
        return _sentence(clauses);

      case SeasonLifeDomain.exploration:
        final SeasonExplorationStats x = report.exploration;
        final int caught = x.fishCaughtQuantity > 0
            ? x.fishCaughtQuantity
            : x.fishSuccessCount;
        final List<String> clauses = <String>[
          if (caught > 0)
            l10n.seasonClauseFishing(caught)
          else if (x.fishAttemptCount > 0)
            l10n.seasonClauseFishingAttempts(x.fishAttemptCount),
          if (x.forageCount > 0) l10n.seasonClauseForaging(x.forageCount),
          if (x.museumDonationCount > 0)
            l10n.seasonClauseMuseum(x.museumDonationCount),
        ];
        if (clauses.isEmpty) {
          return _sentence(<String>[
            l10n.seasonClauseExplorationGeneral(x.activityCount),
          ]);
        }
        return _sentence(clauses);

      case SeasonLifeDomain.growth:
        final SeasonGrowthStats g = report.growth;
        final List<String> clauses = <String>[
          if (g.skillUpCount > 0) l10n.seasonClauseSkillUps(g.skillUpCount),
          if (g.questCompletedCount > 0)
            l10n.seasonClauseQuests(g.questCompletedCount),
          if (g.milestoneCount > 0)
            l10n.seasonClauseMilestones(g.milestoneCount),
        ];
        if (clauses.isEmpty) {
          return _sentence(<String>[
            l10n.seasonClauseGrowthGeneral(g.activityCount),
          ]);
        }
        return _sentence(clauses);

      case SeasonLifeDomain.leisure:
        final SeasonLeisureStats l = report.leisure;
        final List<String> clauses = <String>[
          if (l.outfitChangeCount > 0)
            l10n.seasonClauseOutfitChanges(l.outfitChangeCount),
          if (l.tvWatchedCount > 0)
            l10n.seasonClauseTvWatched(l.tvWatchedCount),
          if (l.homeDecorationCount > 0)
            l10n.seasonClauseHomeDecorations(l.homeDecorationCount),
          if (l.calendarViewedCount > 0)
            l10n.seasonClauseCalendarViewed(l.calendarViewedCount),
        ];
        if (clauses.isEmpty) {
          return null;
        }
        return _sentence(clauses);
    }
  }

  SeasonDomainCopy _buildDomainCopy(
    SeasonLifeDomain domain,
    SeasonMemoryReport report,
  ) {
    final List<SeasonMetricCopy> metrics = switch (domain) {
      SeasonLifeDomain.farming => _farmingMetrics(report.farming),
      SeasonLifeDomain.mining => _miningMetrics(report.mining),
      SeasonLifeDomain.social => _socialMetrics(report.social),
      SeasonLifeDomain.economy => _economyMetrics(report.economy),
      SeasonLifeDomain.exploration => _explorationMetrics(report.exploration),
      SeasonLifeDomain.growth => _growthMetrics(report.growth),
      SeasonLifeDomain.leisure => _leisureMetrics(report.leisure),
    };
    return SeasonDomainCopy(
      domain: domain,
      title: _domainLabel(domain),
      metrics: List.unmodifiable(metrics),
      emptyText: l10n.seasonDomainEmpty,
    );
  }

  List<SeasonMetricCopy> _farmingMetrics(SeasonFarmingStats f) {
    final List<SeasonMetricCopy> metrics = <SeasonMetricCopy>[];
    if (f.plantingCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricPlanting,
          value: l10n.seasonValueTimes(f.plantingCount),
        ),
      );
    }
    if (f.harvestCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricHarvest,
          value: f.harvestItemQuantity > 0
              ? l10n.seasonValueHarvest(f.harvestCount, f.harvestItemQuantity)
              : l10n.seasonValueTimes(f.harvestCount),
        ),
      );
    }
    final List<String> treeParts = <String>[
      if (f.treePlantingCount > 0)
        l10n.seasonValueTreePlantingClause(f.treePlantingCount),
      if (f.treeChoppedCount > 0)
        l10n.seasonValueTreeChoppedClause(f.treeChoppedCount),
    ];
    if (treeParts.isNotEmpty) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricTrees,
          value: _capitalizeFirst(treeParts.join(l10n.seasonValueSeparator)),
        ),
      );
    }
    final List<String> animalParts = <String>[
      if (f.animalPettedCount > 0)
        l10n.seasonValueAnimalPettedClause(f.animalPettedCount),
      if (f.animalProduceCount > 0)
        l10n.seasonValueAnimalProduceClause(f.animalProduceCount),
    ];
    if (animalParts.isNotEmpty) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricAnimals,
          value: _capitalizeFirst(animalParts.join(l10n.seasonValueSeparator)),
        ),
      );
    }
    final List<String> careParts = <String>[
      if (f.tillageCount > 0) l10n.seasonValueTillageClause(f.tillageCount),
      if (f.wateringCount > 0) l10n.seasonValueWateringClause(f.wateringCount),
      if (f.fertilizingCount > 0)
        l10n.seasonValueFertilizingClause(f.fertilizingCount),
    ];
    if (careParts.isNotEmpty) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricFieldCare,
          value: _capitalizeFirst(careParts.join(l10n.seasonValueSeparator)),
        ),
      );
    }
    final List<String> handmadeParts = <String>[
      if (f.artisanGoodsCount > 0)
        l10n.seasonValueArtisanClause(f.artisanGoodsCount),
      if (f.craftedCount > 0) l10n.seasonValueCraftClause(f.craftedCount),
      if (f.cookedCount > 0) l10n.seasonValueCookClause(f.cookedCount),
    ];
    if (handmadeParts.isNotEmpty) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricHandmade,
          value: _capitalizeFirst(
            handmadeParts.join(l10n.seasonValueSeparator),
          ),
        ),
      );
    }
    return metrics;
  }

  List<SeasonMetricCopy> _miningMetrics(SeasonMiningStats m) {
    final List<SeasonMetricCopy> metrics = <SeasonMetricCopy>[];
    if (m.oreMinedCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricOreMined,
          value: l10n.seasonValueTimes(m.oreMinedCount),
        ),
      );
    }
    if (m.monsterDefeatedCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricMonstersDefeated,
          value: l10n.seasonValueMonsters(m.monsterDefeatedCount),
        ),
      );
    }
    if (m.deepestMineFloor != null) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricMineDepth,
          value: l10n.seasonValueMineFloor(m.deepestMineFloor!),
        ),
      );
    }
    if (m.bombCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricBombs,
          value: l10n.seasonValueTimes(m.bombCount),
        ),
      );
    }
    return metrics;
  }

  List<SeasonMetricCopy> _socialMetrics(SeasonSocialStats s) {
    final List<SeasonMetricCopy> metrics = <SeasonMetricCopy>[];
    if (s.dialogueCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricDialogue,
          value: l10n.seasonValueTimes(s.dialogueCount),
        ),
      );
    }
    if (s.giftCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricGifts,
          value: l10n.seasonValueGifts(s.giftCount),
        ),
      );
    }
    if (s.heartEventCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricHeartEvents,
          value: l10n.seasonValueTimes(s.heartEventCount),
        ),
      );
    }
    if (s.phoneCallCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricPhoneCalls,
          value: l10n.seasonValueTimes(s.phoneCallCount),
        ),
      );
    }
    if (s.friendshipGainTotal > 0 || s.friendshipLossTotal > 0) {
      final String value;
      if (s.friendshipGainTotal > 0 && s.friendshipLossTotal > 0) {
        value = l10n.seasonValueFriendshipMixed(
          s.friendshipGainTotal,
          s.friendshipLossTotal,
        );
      } else if (s.friendshipGainTotal > 0) {
        value = l10n.seasonValueFriendshipGain(s.friendshipGainTotal);
      } else {
        value = l10n.seasonValueFriendshipLoss(s.friendshipLossTotal);
      }
      metrics.add(
        SeasonMetricCopy(label: l10n.seasonMetricFriendship, value: value),
      );
    }
    return metrics;
  }

  List<SeasonMetricCopy> _economyMetrics(SeasonEconomyStats e) {
    final List<SeasonMetricCopy> metrics = <SeasonMetricCopy>[];
    if (e.purchaseCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricPurchases,
          value: l10n.seasonValuePurchase(
            e.purchaseCount,
            formatGold(e.spentGold),
          ),
        ),
      );
    }
    if (e.saleCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricSales,
          value: l10n.seasonValueSale(e.saleCount, formatGold(e.saleGold)),
        ),
      );
    }
    if (e.purchaseCount > 0 || e.saleCount > 0 || e.otherGold > 0) {
      final String value;
      if (e.netGold > 0) {
        value = _capitalizeFirst(
          l10n.seasonValueNetIncome(formatGold(e.netGold)),
        );
      } else if (e.netGold < 0) {
        value = _capitalizeFirst(
          l10n.seasonValueNetExpense(formatGold(-e.netGold)),
        );
      } else {
        value = _capitalizeFirst(l10n.seasonValueBalanced);
      }
      metrics.add(
        SeasonMetricCopy(label: l10n.seasonMetricGoldBalance, value: value),
      );
    }
    if (e.otherGold > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricQuestRewards,
          value: l10n.seasonGoldAmount(formatGold(e.otherGold)),
        ),
      );
    }
    return metrics;
  }

  List<SeasonMetricCopy> _explorationMetrics(SeasonExplorationStats x) {
    final List<SeasonMetricCopy> metrics = <SeasonMetricCopy>[];
    final int caught = x.fishCaughtQuantity > 0
        ? x.fishCaughtQuantity
        : x.fishSuccessCount;
    if (x.fishAttemptCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricFishing,
          value: caught > 0
              ? l10n.seasonValueFishingCaught(caught)
              : l10n.seasonValueFishingAttempts(x.fishAttemptCount),
        ),
      );
    }
    if (x.forageCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricForaging,
          value: l10n.seasonValueTimes(x.forageCount),
        ),
      );
    }
    if (x.museumDonationCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricMuseum,
          value: l10n.seasonValueMuseum(x.museumDonationCount),
        ),
      );
    }
    final List<String> digTrashParts = <String>[
      if (x.digCount > 0) l10n.seasonValueDigClause(x.digCount),
      if (x.trashSearchCount > 0)
        l10n.seasonValueTrashClause(x.trashSearchCount),
    ];
    if (digTrashParts.isNotEmpty) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricDiggingTrash,
          value: _capitalizeFirst(
            digTrashParts.join(l10n.seasonValueSeparator),
          ),
        ),
      );
    }
    return metrics;
  }

  List<SeasonMetricCopy> _growthMetrics(SeasonGrowthStats g) {
    final List<SeasonMetricCopy> metrics = <SeasonMetricCopy>[];
    if (g.skillUpCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricSkillUps,
          value: l10n.seasonValueTimes(g.skillUpCount),
        ),
      );
    }
    if (g.questCompletedCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricQuestsCompleted,
          value: l10n.seasonValueQuests(g.questCompletedCount),
        ),
      );
    }
    if (g.questFailedCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricQuestsFailed,
          value: l10n.seasonValueQuests(g.questFailedCount),
        ),
      );
    }
    if (g.milestoneCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricMilestones,
          value: l10n.seasonValueMilestones(g.milestoneCount),
        ),
      );
    }
    return metrics;
  }

  List<SeasonMetricCopy> _leisureMetrics(SeasonLeisureStats l) {
    final List<SeasonMetricCopy> metrics = <SeasonMetricCopy>[];
    if (l.outfitChangeCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricOutfitChanges,
          value: l10n.seasonValueTimes(l.outfitChangeCount),
        ),
      );
    }
    if (l.tvWatchedCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricTvWatched,
          value: l10n.seasonValueTimes(l.tvWatchedCount),
        ),
      );
    }
    if (l.homeDecorationCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricHomeDecorations,
          value: l10n.seasonValueTimes(l.homeDecorationCount),
        ),
      );
    }
    if (l.calendarViewedCount > 0) {
      metrics.add(
        SeasonMetricCopy(
          label: l10n.seasonMetricCalendarViewed,
          value: l10n.seasonValueTimes(l.calendarViewedCount),
        ),
      );
    }
    return metrics;
  }

  String _highlightText(SeasonHighlight highlight) {
    return switch (highlight) {
      FirstCropHarvestHighlight() => _itemHighlightText(
        highlight.itemName,
        l10n.seasonHighlightFirstHarvestItem,
        l10n.seasonHighlightFirstHarvest,
      ),
      FirstMineVisitHighlight() => l10n.seasonHighlightFirstMine,
      FirstFishCatchHighlight() => _itemHighlightText(
        highlight.itemName,
        l10n.seasonHighlightFirstFishItem,
        l10n.seasonHighlightFirstFish,
      ),
      FirstMuseumDonationHighlight() => _itemHighlightText(
        highlight.itemName,
        l10n.seasonHighlightFirstMuseumItem,
        l10n.seasonHighlightFirstMuseum,
      ),
      FirstQuestCompletedHighlight() => l10n.seasonHighlightFirstQuest,
      FirstHeartEventHighlight() => _firstHeartEventText(highlight.npcs),
      SeasonHeartEventHighlight() => _heartEventText(highlight.npcs),
      SeasonSkillLevelUpHighlight() => _skillText(highlight),
      SeasonMilestoneHighlight() => _milestoneText(highlight),
      SeasonSpecialOrderHighlight() => _specialOrderText(highlight),
    };
  }

  String _firstHeartEventText(List<SeasonHeartEventNpc> npcs) {
    final List<SeasonHeartEventNpc> valid = _validHeartEventNpcs(npcs);
    if (valid.isEmpty) {
      return l10n.heartEventFallback(1);
    }
    if (valid.length == 1) {
      return l10n.seasonHighlightFirstHeartEvent(
        valid.first.npcName,
        valid.first.heartLevel,
      );
    }
    return l10n.seasonHighlightFirstHeartEventMulti(_heartEventNames(valid));
  }

  String _heartEventText(List<SeasonHeartEventNpc> npcs) {
    final List<SeasonHeartEventNpc> valid = _validHeartEventNpcs(npcs);
    if (valid.isEmpty) {
      return l10n.heartEventFallback(1);
    }
    if (valid.length == 1) {
      return l10n.heartEventSingle(valid.first.npcName, valid.first.heartLevel);
    }
    return l10n.heartEventMulti(_heartEventNames(valid));
  }

  List<SeasonHeartEventNpc> _validHeartEventNpcs(
    List<SeasonHeartEventNpc> npcs,
  ) {
    return npcs
        .map(
          (SeasonHeartEventNpc npc) => SeasonHeartEventNpc(
            npcName: npc.npcName.trim(),
            heartLevel: npc.heartLevel,
          ),
        )
        .where(
          (SeasonHeartEventNpc npc) =>
              npc.npcName.isNotEmpty && npc.heartLevel >= 1,
        )
        .toList(growable: false);
  }

  String _heartEventNames(List<SeasonHeartEventNpc> npcs) {
    return npcs
        .map(
          (SeasonHeartEventNpc npc) =>
              l10n.heartEventNpcLabel(npc.npcName, npc.heartLevel),
        )
        .join(l10n.seasonClauseSeparator);
  }

  String _itemHighlightText(
    String? itemName,
    String Function(String item) withItem,
    String withoutItem,
  ) {
    final String? item = _nonEmpty(itemName);
    return item == null ? withoutItem : withItem(item);
  }

  String _skillText(SeasonSkillLevelUpHighlight highlight) {
    final String? skill = _nonEmpty(highlight.skillName);
    final int? level = highlight.levelAfter;
    if (skill == null || level == null) {
      return l10n.seasonHighlightSkillFallback;
    }
    final String? profession = _nonEmpty(highlight.professionName);
    if (profession != null) {
      return l10n.seasonHighlightSkillWithProfession(skill, level, profession);
    }
    return l10n.seasonHighlightSkill(skill, level);
  }

  String _milestoneText(SeasonMilestoneHighlight highlight) {
    final String? bundle = _nonEmpty(highlight.bundleName);
    if (bundle != null) {
      return l10n.seasonHighlightMilestoneBundle(bundle);
    }
    final String? area = _nonEmpty(highlight.areaName);
    if (area != null) {
      return l10n.seasonHighlightMilestoneArea(area);
    }
    final String? project = _nonEmpty(highlight.projectName);
    if (project != null) {
      return l10n.seasonHighlightMilestoneProject(project);
    }
    return l10n.seasonHighlightMilestone;
  }

  String _specialOrderText(SeasonSpecialOrderHighlight highlight) {
    final String? name = _nonEmpty(highlight.questName);
    return name == null
        ? l10n.seasonHighlightSpecialOrderFallback
        : l10n.seasonHighlightSpecialOrder(name);
  }

  String _domainLabel(SeasonLifeDomain domain) {
    return switch (domain) {
      SeasonLifeDomain.farming => l10n.seasonDomainFarming,
      SeasonLifeDomain.mining => l10n.seasonDomainMining,
      SeasonLifeDomain.social => l10n.seasonDomainSocial,
      SeasonLifeDomain.economy => l10n.seasonDomainEconomy,
      SeasonLifeDomain.exploration => l10n.seasonDomainExploration,
      SeasonLifeDomain.growth => l10n.seasonDomainGrowth,
      SeasonLifeDomain.leisure => l10n.seasonDomainLeisure,
    };
  }

  String _sentence(List<String> clauses) {
    final String joined = clauses.join(l10n.seasonClauseSeparator);
    return _capitalizeFirst('$joined${l10n.seasonClauseTerminator}');
  }
}

String? _nonEmpty(String? value) {
  final String? trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

String _capitalizeFirst(String text) {
  if (text.isEmpty) {
    return text;
  }
  return '${text[0].toUpperCase()}${text.substring(1)}';
}
