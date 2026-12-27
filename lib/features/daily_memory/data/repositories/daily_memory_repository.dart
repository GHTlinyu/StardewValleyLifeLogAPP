import 'package:drift/drift.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event_details.dart';

/// 每日记忆仓库：只读查询 `life_log.db` 的存档日期与单日原始事件。
///
/// 本层只负责按数据库结构与表关系加载事件及详情，不包含活动分类、
/// 时间轴聚合、收获口径或任何总结文案规则。
class DailyMemoryRepository {
  const DailyMemoryRepository(this._database);

  final LifeLogDatabase _database;

  /// 查询存档下有事件的游戏日期（按最近发生时间倒序）。
  Future<List<String>> loadGameDays(String saveId) async {
    final List<QueryRow> rows = await _database
        .customSelect(
          'SELECT game_day FROM game_events '
          "WHERE save_id = ? AND game_day <> '' "
          'GROUP BY game_day '
          'ORDER BY MIN(occurred_at) DESC, MIN(id) DESC',
          variables: <Variable<Object>>[Variable<String>(saveId)],
          readsFrom: <TableInfo<Table, dynamic>>{_database.gameEvents},
        )
        .get();
    return rows
        .map((QueryRow row) => row.read<String>('game_day'))
        .toList(growable: false);
  }

  /// 加载指定存档、指定游戏日期的全部事件（按现实发生时间排序）。
  Future<List<DailyEvent>> loadDayEvents({
    required String saveId,
    required String gameDay,
  }) async {
    final query = _database.select(_database.gameEvents);
    query.where((t) => t.saveId.equals(saveId) & t.gameDay.equals(gameDay));
    query.orderBy([
      (t) => OrderingTerm.asc(t.occurredAt),
      (t) => OrderingTerm.asc(t.id),
    ]);
    final List<GameEvent> rows = await query.get();
    if (rows.isEmpty) {
      return const <DailyEvent>[];
    }

    final Map<String, List<int>> idsByType = <String, List<int>>{};
    for (final GameEvent row in rows) {
      idsByType.putIfAbsent(row.eventType, () => <int>[]).add(row.id);
    }
    final Map<int, DailyEventDetails> details = await _loadDetails(idsByType);

    return rows
        .map(
          (GameEvent row) => DailyEvent(
            id: row.id,
            eventType: row.eventType,
            category: row.category,
            gameTime: row.gameTime,
            locationName: row.locationName,
            weather: row.weather,
            tileX: row.tileX,
            tileY: row.tileY,
            details: details[row.id],
          ),
        )
        .toList(growable: false);
  }

  Future<Map<int, DailyEventDetails>> _loadDetails(
    Map<String, List<int>> idsByType,
  ) async {
    final Map<int, DailyEventDetails> details = <int, DailyEventDetails>{};

    await _loadNpcDetails(idsByType, details);
    await _loadNpcHeartEventDetails(idsByType, details);
    await _loadTvWatchedDetails(idsByType, details);
    await _loadHomeDecorationDetails(idsByType, details);
    await _loadPhoneCallDetails(idsByType, details);
    await _loadItemFlowDetails(idsByType, details);
    await _loadTrashSearchDetails(idsByType, details);
    await _loadItemQuantityDetailsList(idsByType, details);
    await _loadFishDetails(idsByType, details);
    await _loadDropDetailsList(idsByType, details);
    await _loadMuseumDetails(idsByType, details);
    await _loadQuestDetails(idsByType, details);
    await _loadPlayerFaintedDetails(idsByType, details);
    await _loadMilestoneDetails(idsByType, details);
    await _loadSkillLevelUpDetails(idsByType, details);

    return details;
  }

  Future<void> _loadNpcDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? dialogueIds = idsByType['npc_dialogue'];
    if (dialogueIds != null) {
      final rows = await (_database.select(
        _database.npcDialogueEventDetails,
      )..where((t) => t.gameEventId.isIn(dialogueIds))).get();
      for (final row in rows) {
        details[row.gameEventId] = NpcDialogueDetails(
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
        details[row.gameEventId] = NpcGiftDetails(
          npcName: row.npcName,
          itemName: row.itemName,
          reaction: row.reaction,
        );
      }
    }

    final List<int>? friendshipIds = idsByType['npc_friendship_changed'];
    if (friendshipIds != null) {
      final rows = await (_database.select(
        _database.npcFriendshipChangedEventDetails,
      )..where((t) => t.gameEventId.isIn(friendshipIds))).get();
      for (final row in rows) {
        details[row.gameEventId] = NpcFriendshipDetails(
          npcName: row.npcName,
          friendshipBefore: row.friendshipBefore,
          friendshipAfter: row.friendshipAfter,
          friendshipChange: row.friendshipChange,
          changeReason: row.changeReason,
        );
      }
    }
  }

  Future<void> _loadNpcHeartEventDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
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
    final Map<int, List<NpcHeartEventNpc>> grouped =
        <int, List<NpcHeartEventNpc>>{};
    for (final NpcHeartEventDetail row in rows) {
      final String displayName = row.npcName.trim();
      final String npcName = displayName.isNotEmpty
          ? displayName
          : row.npcId.trim();
      if (npcName.isEmpty) {
        continue;
      }
      grouped
          .putIfAbsent(row.gameEventId, () => <NpcHeartEventNpc>[])
          .add(
            NpcHeartEventNpc(npcName: npcName, heartLevel: row.heartLevelEvent),
          );
    }
    for (final MapEntry<int, List<NpcHeartEventNpc>> entry in grouped.entries) {
      details[entry.key] = NpcHeartEventDetails(
        npcs: List.unmodifiable(entry.value),
      );
    }
  }

  Future<void> _loadTvWatchedDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['tv_watched'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.tvWatchedEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = TvWatchedDetails(
        programId: row.programId,
        programName: row.programName,
      );
    }
  }

  Future<void> _loadHomeDecorationDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['home_decoration'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.homeDecorationEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = HomeDecorationDetails(itemName: row.itemName);
    }
  }

  Future<void> _loadPhoneCallDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['phone_call'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.phoneCallEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = PhoneCallDetails(
        npcName: row.npcName,
        actionId: row.actionId,
        actionName: row.actionName,
      );
    }
  }

  Future<void> _loadItemFlowDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? purchasedIds = idsByType['item_purchased'];
    if (purchasedIds != null) {
      final rows = await (_database.select(
        _database.itemPurchasedEventDetails,
      )..where((t) => t.gameEventId.isIn(purchasedIds))).get();
      for (final row in rows) {
        details[row.gameEventId] = ItemFlowDetails(
          itemName: row.itemName,
          quantity: row.quantity,
          totalPrice: row.totalPrice,
          shopName: row.shopName,
        );
      }
    }

    final List<int>? soldIds = idsByType['item_sold'];
    if (soldIds != null) {
      final rows = await (_database.select(
        _database.itemSoldEventDetails,
      )..where((t) => t.gameEventId.isIn(soldIds))).get();
      for (final row in rows) {
        details[row.gameEventId] = ItemFlowDetails(
          itemName: row.itemName,
          quantity: row.quantity,
          totalPrice: row.totalPrice,
          shopName: row.shopName,
        );
      }
    }
  }

  Future<void> _loadTrashSearchDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['trash_can_search'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.trashCanSearchEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = TrashSearchDetails(
        itemName: row.itemName,
        quantity: row.quantity,
        isMegaSuccess: row.isMegaSuccess,
      );
    }
  }

  Future<void> _loadItemQuantityDetailsList(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? harvestIds = idsByType['crop_harvest'];
    if (harvestIds != null) {
      await _loadItemQuantityRows<CropHarvestEventDetail>(
        ids: harvestIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.cropHarvestEventDetails,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (CropHarvestEventDetail row) => row.gameEventId,
        itemName: (CropHarvestEventDetail row) => row.itemName,
        quantity: (CropHarvestEventDetail row) => row.quantity,
        details: details,
      );
    }

    final List<int>? forageIds = idsByType['forage_collected'];
    if (forageIds != null) {
      await _loadItemQuantityRows<ForageCollectedEventDetail>(
        ids: forageIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.forageCollectedEventDetails,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (ForageCollectedEventDetail row) => row.gameEventId,
        itemName: (ForageCollectedEventDetail row) => row.itemName,
        quantity: (ForageCollectedEventDetail row) => row.quantity,
        details: details,
      );
    }

    final List<int>? craftedIds = idsByType['item_crafted'];
    if (craftedIds != null) {
      await _loadItemQuantityRows<ItemCraftedEventDetail>(
        ids: craftedIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.itemCraftedEventDetails,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (ItemCraftedEventDetail row) => row.gameEventId,
        itemName: (ItemCraftedEventDetail row) => row.itemName,
        quantity: (ItemCraftedEventDetail row) => row.quantity,
        details: details,
      );
    }

    final List<int>? cookedIds = idsByType['item_cooked'];
    if (cookedIds != null) {
      await _loadItemQuantityRows<ItemCookedEventDetail>(
        ids: cookedIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.itemCookedEventDetails,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (ItemCookedEventDetail row) => row.gameEventId,
        itemName: (ItemCookedEventDetail row) => row.itemName,
        quantity: (ItemCookedEventDetail row) => row.quantity,
        details: details,
      );
    }

    final List<int>? artisanIds = idsByType['artisan_goods_harvest'];
    if (artisanIds != null) {
      await _loadItemQuantityRows<ArtisanGoodsHarvestEventDetail>(
        ids: artisanIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.artisanGoodsHarvestEventDetails,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (ArtisanGoodsHarvestEventDetail row) => row.gameEventId,
        itemName: (ArtisanGoodsHarvestEventDetail row) => row.itemName,
        quantity: (ArtisanGoodsHarvestEventDetail row) => row.quantity,
        details: details,
      );
    }

    final List<int>? produceIds = idsByType['animal_produce_collected'];
    if (produceIds != null) {
      await _loadItemQuantityRows<AnimalProduceCollectedEventDetail>(
        ids: produceIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.animalProduceCollectedEventDetails,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (AnimalProduceCollectedEventDetail row) => row.gameEventId,
        itemName: (AnimalProduceCollectedEventDetail row) => row.itemName,
        quantity: (AnimalProduceCollectedEventDetail row) => row.quantity,
        details: details,
      );
    }
  }

  Future<void> _loadItemQuantityRows<T>({
    required List<int> ids,
    required Future<List<T>> Function(List<int> ids) loadRows,
    required int Function(T row) eventId,
    required String Function(T row) itemName,
    required int Function(T row) quantity,
    required Map<int, DailyEventDetails> details,
  }) async {
    final List<T> rows = await loadRows(ids);
    for (final T row in rows) {
      details[eventId(row)] = ItemQuantityDetails(
        itemName: itemName(row),
        quantity: quantity(row),
      );
    }
  }

  Future<void> _loadFishDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? fishIds = idsByType['fish_caught'];
    if (fishIds == null) {
      return;
    }
    final detailRows = await (_database.select(
      _database.fishCaughtEventDetails,
    )..where((t) => t.gameEventId.isIn(fishIds))).get();
    final treasureRows = await (_database.select(
      _database.fishCaughtEventTreasures,
    )..where((t) => t.gameEventId.isIn(fishIds))).get();

    final Map<int, List<ItemStack>> treasuresByEvent = <int, List<ItemStack>>{};
    for (final row in treasureRows) {
      treasuresByEvent
          .putIfAbsent(row.gameEventId, () => <ItemStack>[])
          .add(
            ItemStack(
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
            ),
          );
    }
    for (final row in detailRows) {
      details[row.gameEventId] = FishCaughtDetails(
        itemName: row.itemName,
        quantity: row.quantity,
        isPerfect: row.isPerfect,
        hasTreasure: row.hasTreasure,
        treasures: List.unmodifiable(
          treasuresByEvent[row.gameEventId] ?? const <ItemStack>[],
        ),
      );
    }
  }

  Future<void> _loadDropDetailsList(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? hoeIds = idsByType['hoe_digging'];
    if (hoeIds != null) {
      await _loadDropRows<HoeDiggingEventDrop>(
        ids: hoeIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.hoeDiggingEventDrops,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (HoeDiggingEventDrop row) => row.gameEventId,
        itemId: (HoeDiggingEventDrop row) => row.itemId,
        itemName: (HoeDiggingEventDrop row) => row.itemName,
        quantity: (HoeDiggingEventDrop row) => row.quantity,
        details: details,
      );
    }

    final List<int>? treeIds = idsByType['tree_chopped'];
    if (treeIds != null) {
      await _loadDropRows<TreeChoppedEventDrop>(
        ids: treeIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.treeChoppedEventDrops,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (TreeChoppedEventDrop row) => row.gameEventId,
        itemId: (TreeChoppedEventDrop row) => row.itemId,
        itemName: (TreeChoppedEventDrop row) => row.itemName,
        quantity: (TreeChoppedEventDrop row) => row.quantity,
        details: details,
      );
    }

    final List<int>? oreIds = idsByType['ore_mined'];
    if (oreIds != null) {
      await _loadDropRows<OreMinedEventDrop>(
        ids: oreIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.oreMinedEventDrops,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (OreMinedEventDrop row) => row.gameEventId,
        itemId: (OreMinedEventDrop row) => row.itemId,
        itemName: (OreMinedEventDrop row) => row.itemName,
        quantity: (OreMinedEventDrop row) => row.quantity,
        details: details,
      );
    }

    final List<int>? monsterIds = idsByType['monster_defeated'];
    if (monsterIds != null) {
      await _loadDropRows<MonsterDefeatedEventDrop>(
        ids: monsterIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.monsterDefeatedEventDrops,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (MonsterDefeatedEventDrop row) => row.gameEventId,
        itemId: (MonsterDefeatedEventDrop row) => row.itemId,
        itemName: (MonsterDefeatedEventDrop row) => row.itemName,
        quantity: (MonsterDefeatedEventDrop row) => row.quantity,
        details: details,
      );
    }

    final List<int>? bombIds = idsByType['bomb_exploded'];
    if (bombIds != null) {
      await _loadDropRows<BombExplosionEventDrop>(
        ids: bombIds,
        loadRows: (List<int> ids) => (_database.select(
          _database.bombExplosionEventDrops,
        )..where((t) => t.gameEventId.isIn(ids))).get(),
        eventId: (BombExplosionEventDrop row) => row.gameEventId,
        itemId: (BombExplosionEventDrop row) => row.itemId,
        itemName: (BombExplosionEventDrop row) => row.itemName,
        quantity: (BombExplosionEventDrop row) => row.quantity,
        details: details,
      );
    }
  }

  Future<void> _loadDropRows<T>({
    required List<int> ids,
    required Future<List<T>> Function(List<int> ids) loadRows,
    required int Function(T row) eventId,
    required String Function(T row) itemId,
    required String Function(T row) itemName,
    required int Function(T row) quantity,
    required Map<int, DailyEventDetails> details,
  }) async {
    final List<T> rows = await loadRows(ids);
    final Map<int, List<ItemStack>> dropsByEvent = <int, List<ItemStack>>{};
    for (final T row in rows) {
      dropsByEvent
          .putIfAbsent(eventId(row), () => <ItemStack>[])
          .add(
            ItemStack(
              itemId: itemId(row),
              itemName: itemName(row),
              quantity: quantity(row),
            ),
          );
    }
    for (final MapEntry<int, List<ItemStack>> entry in dropsByEvent.entries) {
      details[entry.key] = DropsDetails(drops: List.unmodifiable(entry.value));
    }
  }

  Future<void> _loadMuseumDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['museum_donation_event'];
    if (ids == null) {
      return;
    }
    final detailRows = await (_database.select(
      _database.museumDonationEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    final rewardRows = await (_database.select(
      _database.museumDonationEventReward,
    )..where((t) => t.gameEventId.isIn(ids))).get();

    final Map<int, List<ItemStack>> rewardsByEvent = <int, List<ItemStack>>{};
    for (final row in rewardRows) {
      final String? rewardName = row.rewardItemName;
      if (rewardName == null || rewardName.trim().isEmpty) {
        continue;
      }
      rewardsByEvent
          .putIfAbsent(row.gameEventId, () => <ItemStack>[])
          .add(
            ItemStack(
              itemId: row.rewardItemId ?? '',
              itemName: rewardName,
              quantity: row.quantity,
            ),
          );
    }
    for (final row in detailRows) {
      details[row.gameEventId] = MuseumDonationDetails(
        itemName: row.itemName,
        rewards: List.unmodifiable(
          rewardsByEvent[row.gameEventId] ?? const <ItemStack>[],
        ),
      );
    }
  }

  Future<void> _loadQuestDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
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

    final Map<int, List<QuestReward>> rewardsByEvent =
        <int, List<QuestReward>>{};
    for (final row in rewardRows) {
      rewardsByEvent
          .putIfAbsent(row.gameEventId, () => <QuestReward>[])
          .add(
            QuestReward(
              type: row.rewardType,
              name: row.rewardName,
              quantity: row.quantity,
            ),
          );
    }
    for (final row in detailRows) {
      details[row.gameEventId] = QuestDetails(
        questId: row.questId,
        questName: row.questName,
        status: row.status,
        rewards: List.unmodifiable(
          rewardsByEvent[row.gameEventId] ?? const <QuestReward>[],
        ),
      );
    }
  }

  Future<void> _loadPlayerFaintedDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['player_fainted'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.playerFaintedEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = PlayerFaintedDetails(
        monsterName: row.monsterName,
        floorLevel: row.floorLevel,
      );
    }
  }

  Future<void> _loadMilestoneDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['milestone_event'];
    if (ids == null) {
      return;
    }
    final detailRows = await (_database.select(
      _database.milestoneEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    final rewardRows = await (_database.select(
      _database.milestoneEventRewards,
    )..where((t) => t.gameEventId.isIn(ids))).get();

    final Map<int, List<ItemStack>> rewardsByEvent = <int, List<ItemStack>>{};
    for (final row in rewardRows) {
      if (row.rewardType != 'item' || row.rewardName.trim().isEmpty) {
        continue;
      }
      rewardsByEvent
          .putIfAbsent(row.gameEventId, () => <ItemStack>[])
          .add(
            ItemStack(
              itemId: row.rewardId,
              itemName: row.rewardName,
              quantity: row.quantity,
            ),
          );
    }
    for (final row in detailRows) {
      details[row.gameEventId] = MilestoneDetails(
        bundleName: row.bundleName,
        areaName: row.areaName,
        projectName: row.projectName,
        itemRewards: List.unmodifiable(
          rewardsByEvent[row.gameEventId] ?? const <ItemStack>[],
        ),
      );
    }
  }

  Future<void> _loadSkillLevelUpDetails(
    Map<String, List<int>> idsByType,
    Map<int, DailyEventDetails> details,
  ) async {
    final List<int>? ids = idsByType['skill_level_up'];
    if (ids == null) {
      return;
    }
    final rows = await (_database.select(
      _database.skillLevelUpEventDetails,
    )..where((t) => t.gameEventId.isIn(ids))).get();
    for (final row in rows) {
      details[row.gameEventId] = SkillLevelUpDetails(
        skillName: row.skillName,
        levelAfter: row.levelAfter,
        professionName: row.professionName,
      );
    }
  }
}
