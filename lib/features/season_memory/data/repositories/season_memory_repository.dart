import 'package:drift/drift.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database.dart';
import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_event_details.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_first_milestone.dart';

/// 季节回忆仓库：只读查询 `life_log.db` 的季节日期、单季事件与全存档首次事件日期。
///
/// 本层只负责按数据库结构加载数据，不包含领域统计、亮点规则或任何总结文案。
class SeasonMemoryRepository {
  const SeasonMemoryRepository(this._database);

  final LifeLogDatabase _database;

  /// 查询存档下按季节分组的游戏日期；无法解析格式的日期会被忽略。
  Future<Map<StardewSeasonId, List<String>>> loadSeasonDays(
    String saveId,
  ) async {
    final List<QueryRow> rows = await _database
        .customSelect(
          'SELECT DISTINCT game_day FROM game_events WHERE save_id = ?',
          variables: <Variable<Object>>[Variable<String>(saveId)],
          readsFrom: <TableInfo<Table, dynamic>>{_database.gameEvents},
        )
        .get();
    final Map<StardewSeasonId, List<String>> result =
        <StardewSeasonId, List<String>>{};
    for (final QueryRow row in rows) {
      final String gameDay = row.read<String>('game_day');
      final StardewDate? date = parseStardewDate(gameDay);
      if (date == null) {
        continue;
      }
      result.putIfAbsent(date.seasonId, () => <String>[]).add(gameDay);
    }
    return result;
  }

  /// 加载指定存档、指定季节日期集合内的全部事件（按发生时间排序）。
  Future<List<SeasonEvent>> loadSeasonEvents({
    required String saveId,
    required List<String> gameDays,
  }) async {
    if (gameDays.isEmpty) {
      return const <SeasonEvent>[];
    }
    final query = _database.select(_database.gameEvents);
    query.where((t) => t.saveId.equals(saveId) & t.gameDay.isIn(gameDays));
    query.orderBy([
      (t) => OrderingTerm.asc(t.occurredAt),
      (t) => OrderingTerm.asc(t.id),
    ]);
    final List<GameEvent> rows = await query.get();
    if (rows.isEmpty) {
      return const <SeasonEvent>[];
    }

    final Map<String, List<int>> idsByType = <String, List<int>>{};
    for (final GameEvent row in rows) {
      idsByType.putIfAbsent(row.eventType, () => <int>[]).add(row.id);
    }
    final Map<int, SeasonEventDetails> details = await _loadDetails(idsByType);
    return rows
        .map(
          (GameEvent row) => SeasonEvent(
            id: row.id,
            eventType: row.eventType,
            category: row.category,
            gameDay: row.gameDay,
            details: details[row.id],
          ),
        )
        .toList(growable: false);
  }

  /// 查询全存档内各类「首次事件」发生的游戏日期；尚未发生时不出现在结果中。
  Future<Map<SeasonFirstMilestone, String>> loadFirstOccurrences(
    String saveId,
  ) async {
    final Map<SeasonFirstMilestone, String> result =
        <SeasonFirstMilestone, String>{};

    Future<void> loadFirst(
      SeasonFirstMilestone milestone,
      String sql, {
      Set<TableInfo<Table, dynamic>>? tables,
    }) async {
      final List<QueryRow> rows = await _database
          .customSelect(
            sql,
            variables: <Variable<Object>>[Variable<String>(saveId)],
            readsFrom:
                tables ?? <TableInfo<Table, dynamic>>{_database.gameEvents},
          )
          .get();
      if (rows.isNotEmpty) {
        result[milestone] = rows.first.read<String>('game_day');
      }
    }

    await loadFirst(
      SeasonFirstMilestone.cropHarvest,
      "SELECT game_day FROM game_events "
      "WHERE save_id = ? AND event_type = 'crop_harvest' AND category = 'crop' "
      'ORDER BY occurred_at ASC, id ASC LIMIT 1',
    );
    await loadFirst(
      SeasonFirstMilestone.mineVisit,
      'SELECT game_day FROM game_events '
      "WHERE save_id = ? AND event_type IN ('ore_mined', 'monster_defeated', 'bomb_exploded') "
      'ORDER BY occurred_at ASC, id ASC LIMIT 1',
    );
    await loadFirst(
      SeasonFirstMilestone.fishCatch,
      'SELECT game_day FROM game_events '
      "WHERE save_id = ? AND event_type = 'fish_caught' AND category = 'success' "
      'ORDER BY occurred_at ASC, id ASC LIMIT 1',
    );
    await loadFirst(
      SeasonFirstMilestone.museumDonation,
      'SELECT game_day FROM game_events '
      "WHERE save_id = ? AND event_type = 'museum_donation_event' "
      'ORDER BY occurred_at ASC, id ASC LIMIT 1',
    );
    await loadFirst(
      SeasonFirstMilestone.questCompleted,
      "SELECT ge.game_day AS game_day FROM game_events ge "
      'INNER JOIN quest_event_details d ON d.game_event_id = ge.id '
      "WHERE ge.save_id = ? AND ge.event_type = 'quest_event' "
      "AND d.status = 'completed' "
      'ORDER BY ge.occurred_at ASC, ge.id ASC LIMIT 1',
      tables: <TableInfo<Table, dynamic>>{
        _database.gameEvents,
        _database.questEventDetails,
      },
    );
    await loadFirst(
      SeasonFirstMilestone.heartEvent,
      "SELECT ge.game_day AS game_day FROM game_events ge "
      'INNER JOIN npc_heart_event_details d ON d.game_event_id = ge.id '
      "WHERE ge.save_id = ? AND ge.event_type = 'npc_heart_event' "
      'AND d.heart_level_event >= 1 '
      'ORDER BY ge.occurred_at ASC, ge.id ASC LIMIT 1',
      tables: <TableInfo<Table, dynamic>>{
        _database.gameEvents,
        _database.npcHeartEventDetails,
      },
    );
    return result;
  }

  Future<Map<int, SeasonEventDetails>> _loadDetails(
    Map<String, List<int>> idsByType,
  ) async {
    final Map<int, SeasonEventDetails> details = <int, SeasonEventDetails>{};
    await _loadNpcDetails(idsByType, details);
    await _loadHeartEventDetails(idsByType, details);
    await _loadItemFlowDetails(idsByType, details);
    await _loadCropHarvestDetails(idsByType, details);
    await _loadFishDetails(idsByType, details);
    await _loadMuseumDetails(idsByType, details);
    await _loadQuestDetails(idsByType, details);
    await _loadSkillDetails(idsByType, details);
    await _loadMilestoneDetails(idsByType, details);
    await _loadMonsterDetails(idsByType, details);
    await _loadFaintedDetails(idsByType, details);
    return details;
  }

  Future<void> _loadNpcDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? dialogueIds = idsByType['npc_dialogue'];
    if (dialogueIds != null) {
      final rows = await (_database.select(
        _database.npcDialogueEventDetails,
      )..where((t) => t.gameEventId.isIn(dialogueIds))).get();
      for (final row in rows) {
        details[row.gameEventId] = SeasonNpcDetails(
          npcName: row.npcDisplayName,
        );
      }
    }

    final List<int>? giftIds = idsByType['npc_gift'];
    if (giftIds != null) {
      final rows = await (_database.select(
        _database.npcGiftEventDetails,
      )..where((t) => t.gameEventId.isIn(giftIds))).get();
      for (final row in rows) {
        details[row.gameEventId] = SeasonNpcDetails(npcName: row.npcName);
      }
    }

    final List<int>? friendshipIds = idsByType['npc_friendship_changed'];
    if (friendshipIds != null) {
      final rows = await (_database.select(
        _database.npcFriendshipChangedEventDetails,
      )..where((t) => t.gameEventId.isIn(friendshipIds))).get();
      for (final row in rows) {
        details[row.gameEventId] = SeasonFriendshipDetails(
          npcId: row.npcId,
          npcName: row.npcName,
          friendshipChange: row.friendshipChange,
        );
      }
    }
  }

  Future<void> _loadHeartEventDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['npc_heart_event'];
    if (ids == null) {
      return;
    }
    final List<NpcHeartEventDetail> rows =
        await (_database.select(
            _database.npcHeartEventDetails,
          )..where((t) => t.gameEventId.isIn(ids))).get()
          ..sort((NpcHeartEventDetail a, NpcHeartEventDetail b) {
            return a.id.compareTo(b.id);
          });
    final Map<int, List<SeasonHeartEventNpc>> grouped =
        <int, List<SeasonHeartEventNpc>>{};
    for (final NpcHeartEventDetail row in rows) {
      final String displayName = row.npcName.trim();
      final String npcName = displayName.isNotEmpty
          ? displayName
          : row.npcId.trim();
      if (npcName.isEmpty) {
        continue;
      }
      grouped
          .putIfAbsent(row.gameEventId, () => <SeasonHeartEventNpc>[])
          .add(
            SeasonHeartEventNpc(
              npcName: npcName,
              heartLevel: row.heartLevelEvent,
            ),
          );
    }
    for (final MapEntry<int, List<SeasonHeartEventNpc>> entry
        in grouped.entries) {
      details[entry.key] = SeasonHeartEventDetails(
        npcs: List.unmodifiable(entry.value),
      );
    }
  }

  Future<void> _loadItemFlowDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? purchasedIds = idsByType['item_purchased'];
    if (purchasedIds != null) {
      final rows = await (_database.select(
        _database.itemPurchasedEventDetails,
      )..where((t) => t.gameEventId.isIn(purchasedIds))).get();
      for (final row in rows) {
        details[row.gameEventId] = SeasonItemFlowDetails(
          itemName: row.itemName,
          quantity: row.quantity,
          totalPrice: row.totalPrice,
        );
      }
    }

    final List<int>? soldIds = idsByType['item_sold'];
    if (soldIds != null) {
      final rows = await (_database.select(
        _database.itemSoldEventDetails,
      )..where((t) => t.gameEventId.isIn(soldIds))).get();
      for (final row in rows) {
        details[row.gameEventId] = SeasonItemFlowDetails(
          itemName: row.itemName,
          quantity: row.quantity,
          totalPrice: row.totalPrice,
        );
      }
    }
  }

  Future<void> _loadCropHarvestDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['crop_harvest'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.cropHarvestEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = SeasonCropHarvestDetails(
        itemName: row.itemName,
        quantity: row.quantity,
      );
    }
  }

  Future<void> _loadFishDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['fish_caught'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.fishCaughtEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = SeasonFishDetails(
        itemName: row.itemName,
        quantity: row.quantity,
      );
    }
  }

  Future<void> _loadMuseumDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['museum_donation_event'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.museumDonationEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = SeasonMuseumDetails(itemName: row.itemName);
    }
  }

  Future<void> _loadQuestDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['quest_event'];
    if (ids == null) {
      return;
    }
    final detailRows = await (_database.select(
      _database.questEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    final rewardRows = await (_database.select(
      _database.questEventRewards,
    )..where((t) => t.gameEventId.isIn(ids))).get();

    final Map<int, int> moneyRewardsByEvent = <int, int>{};
    for (final row in rewardRows) {
      if (row.rewardType == 'money' && row.quantity > 0) {
        moneyRewardsByEvent.update(
          row.gameEventId,
          (int current) => current + row.quantity,
          ifAbsent: () => row.quantity,
        );
      }
    }
    for (final row in detailRows) {
      details[row.gameEventId] = SeasonQuestDetails(
        questId: row.questId,
        questName: row.questName,
        status: row.status,
        moneyReward: moneyRewardsByEvent[row.gameEventId] ?? 0,
      );
    }
  }

  Future<void> _loadSkillDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['skill_level_up'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.skillLevelUpEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = SeasonSkillDetails(
        skillName: row.skillName,
        levelAfter: row.levelAfter,
        professionName: row.professionName,
      );
    }
  }

  Future<void> _loadMilestoneDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['milestone_event'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.milestoneEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = SeasonMilestoneDetails(
        bundleName: row.bundleName,
        areaName: row.areaName,
        projectName: row.projectName,
      );
    }
  }

  Future<void> _loadMonsterDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['monster_defeated'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.monsterDefeatedEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = SeasonMonsterDetails(
        floorLevel: row.floorLevel,
      );
    }
  }

  Future<void> _loadFaintedDetails(
    Map<String, List<int>> idsByType,
    Map<int, SeasonEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['player_fainted'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.playerFaintedEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = SeasonFaintedDetails(
        floorLevel: row.floorLevel,
      );
    }
  }
}
