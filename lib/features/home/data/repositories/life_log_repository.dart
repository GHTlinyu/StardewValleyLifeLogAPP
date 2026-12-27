import 'package:drift/drift.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/life_log_database.dart'
    as drift_db;
import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event_detail.dart';

/// 读取 `life_log.db` 并转换为领域模型的仓库。
class LifeLogRepository {
  const LifeLogRepository(this._database);

  final drift_db.LifeLogDatabase _database;

  /// 读取全部事件（按发生时间倒序，时间相同按 id 倒序），并批量加载详情与子表数据。
  Future<List<LifeLogEvent>> loadEvents() async {
    final List<drift_db.GameEvent> rows =
        await (_database.select(_database.gameEvents)..orderBy([
              (t) => OrderingTerm(
                expression: t.occurredAt,
                mode: OrderingMode.desc,
              ),
              (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
            ]))
            .get();

    if (rows.isEmpty) {
      return const <LifeLogEvent>[];
    }

    final Map<String, List<int>> idsByType = <String, List<int>>{};
    for (final drift_db.GameEvent row in rows) {
      idsByType.putIfAbsent(row.eventType, () => <int>[]).add(row.id);
    }

    final Map<int, LifeLogEventDetail> details = <int, LifeLogEventDetail>{};
    for (final MapEntry<String, List<int>> entry in idsByType.entries) {
      details.addAll(await _loadDetails(entry.key, entry.value));
    }

    return rows
        .map(
          (drift_db.GameEvent row) => LifeLogEvent(
            id: row.id,
            eventType: row.eventType,
            category: row.category,
            saveId: row.saveId,
            gameDay: row.gameDay,
            gameTime: row.gameTime,
            occurredAt: DateTime.tryParse(row.occurredAt),
            whichFarm: row.whichFarm,
            locationName: row.locationName,
            tileX: row.tileX,
            tileY: row.tileY,
            weather: row.weather,
            dailyLuck: row.dailyLuck,
            detail: details[row.id],
          ),
        )
        .toList();
  }

  Future<Map<int, LifeLogEventDetail>> _loadDetails(
    String eventType,
    List<int> eventIds,
  ) async {
    switch (eventType) {
      case 'npc_dialogue':
        final rows = await (_database.select(
          _database.npcDialogueEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: NpcDialogueEventDetail(
              npcName: row.npcName,
              npcDisplayName: row.npcDisplayName,
              dialogueText: row.dialogueText,
            ),
        };

      case 'hoe_digging':
        final details = await (_database.select(
          _database.hoeDiggingEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final drops = await (_database.select(
          _database.hoeDiggingEventDrops,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final dropsByEvent = _groupByEventId(drops, (d) => d.gameEventId);
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: HoeDiggingEventDetail(
              hoeLevel: detail.hoeLevel,
              staminaCost: detail.staminaCost,
              isCharged: detail.isCharged,
              drops: (dropsByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (drop) => LifeLogItemEntry(
                      itemId: drop.itemId,
                      itemName: drop.itemName,
                      quantity: drop.quantity,
                      quality: drop.quality,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'item_purchased':
        final rows = await (_database.select(
          _database.itemPurchasedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: ItemPurchasedEventDetail(
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
              quality: row.quality,
              unitPrice: row.unitPrice,
              totalPrice: row.totalPrice,
              shopId: row.shopId,
              shopName: row.shopName,
            ),
        };

      case 'item_sold':
        final rows = await (_database.select(
          _database.itemSoldEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: ItemSoldEventDetail(
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
              quality: row.quality,
              unitPrice: row.unitPrice,
              totalPrice: row.totalPrice,
              channel: row.channel,
              shopId: row.shopId,
              shopName: row.shopName,
            ),
        };

      case 'trash_can_search':
        final rows = await (_database.select(
          _database.trashCanSearchEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: TrashCanSearchEventDetail(
              trashCanId: row.trashCanId,
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
              quality: row.quality,
              isMegaSuccess: row.isMegaSuccess,
              isDoubleMegaSuccess: row.isDoubleMegaSuccess,
              witnessNpcId: row.witnessNpcId,
              witnessNpcName: row.witnessNpcName,
              friendshipChange: row.friendshipChange,
            ),
        };

      case 'crop_planting':
        final rows = await (_database.select(
          _database.cropPlantingEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: CropPlantingEventDetail(
              seedId: row.seedId,
              seedName: row.seedName,
              isGardenPot: row.isGardenPot,
            ),
        };

      case 'crop_watering':
        final rows = await (_database.select(
          _database.cropWateringEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: CropWateringEventDetail(
              cropItemId: row.cropItemId,
              cropItemName: row.cropItemName,
              canLevel: row.canLevel,
              isCharged: row.isCharged,
              staminaCost: row.staminaCost,
              isGardenPot: row.isGardenPot,
            ),
        };

      case 'crop_fertilizing':
        final rows = await (_database.select(
          _database.cropFertilizingEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: CropFertilizingEventDetail(
              fertilizerId: row.fertilizerId,
              fertilizerName: row.fertilizerName,
              cropItemId: row.cropItemId,
              cropItemName: row.cropItemName,
              isGardenPot: row.isGardenPot,
            ),
        };

      case 'tree_planting':
        final rows = await (_database.select(
          _database.treePlantingEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: TreePlantingEventDetail(
              itemId: row.itemId,
              itemName: row.itemName,
              isGardenPot: row.isGardenPot,
            ),
        };

      case 'grass_planting':
        final rows = await (_database.select(
          _database.grassPlantingEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: GrassPlantingEventDetail(
              itemId: row.itemId,
              itemName: row.itemName,
            ),
        };

      case 'crop_harvest':
        final rows = await (_database.select(
          _database.cropHarvestEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: CropHarvestEventDetail(
              harvestType: row.harvestType,
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
              quality: row.quality,
            ),
        };

      case 'fish_caught':
        final details = await (_database.select(
          _database.fishCaughtEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final treasures = await (_database.select(
          _database.fishCaughtEventTreasures,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final treasuresByEvent = _groupByEventId(
          treasures,
          (t) => t.gameEventId,
        );
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: FishCaughtEventDetail(
              itemId: detail.itemId,
              itemName: detail.itemName,
              quantity: detail.quantity,
              quality: detail.quality,
              fishSize: detail.fishSize,
              isPerfect: detail.isPerfect,
              hasTreasure: detail.hasTreasure,
              durationSeconds: detail.durationSeconds,
              treasures: (treasuresByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (item) => LifeLogItemEntry(
                      itemId: item.itemId,
                      itemName: item.itemName,
                      quantity: item.quantity,
                      quality: item.quality,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'forage_collected':
        final rows = await (_database.select(
          _database.forageCollectedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: ForageCollectedEventDetail(
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
              quality: row.quality,
            ),
        };

      case 'tree_chopped':
        final details = await (_database.select(
          _database.treeChoppedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final drops = await (_database.select(
          _database.treeChoppedEventDrops,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final dropsByEvent = _groupByEventId(drops, (d) => d.gameEventId);
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: TreeChoppedEventDetail(
              treeType: detail.treeType,
              drops: (dropsByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (drop) => LifeLogItemEntry(
                      itemId: drop.itemId,
                      itemName: drop.itemName,
                      quantity: drop.quantity,
                      quality: drop.quality,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'ore_mined':
        final details = await (_database.select(
          _database.oreMinedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final drops = await (_database.select(
          _database.oreMinedEventDrops,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final dropsByEvent = _groupByEventId(drops, (d) => d.gameEventId);
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: OreMinedEventDetail(
              stoneId: detail.stoneId,
              stoneType: detail.stoneType,
              pickaxeLevel: detail.pickaxeLevel,
              drops: (dropsByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (drop) => LifeLogItemEntry(
                      itemId: drop.itemId,
                      itemName: drop.itemName,
                      quantity: drop.quantity,
                      quality: drop.quality,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'museum_donation_event':
        final details = await (_database.select(
          _database.museumDonationEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final rewards = await (_database.select(
          _database.museumDonationEventReward,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final rewardsByEvent = _groupByEventId(rewards, (r) => r.gameEventId);
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: MuseumDonationEventDetail(
              itemId: detail.itemId,
              itemName: detail.itemName,
              rewards: (rewardsByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (reward) => LifeLogMuseumReward(
                      rewardId: reward.rewardId,
                      rewardItemId: reward.rewardItemId,
                      rewardItemName: reward.rewardItemName,
                      quantity: reward.quantity,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'quest_event':
        final details = await (_database.select(
          _database.questEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final rewards = await (_database.select(
          _database.questEventRewards,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final rewardsByEvent = _groupByEventId(rewards, (r) => r.gameEventId);
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: QuestEventDetail(
              questId: detail.questId,
              questName: detail.questName,
              questDescription: detail.questDescription,
              currentObjective: detail.currentObjective,
              npcId: detail.npcId,
              npcName: detail.npcName,
              status: detail.status,
              rewards: (rewardsByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (reward) => LifeLogQuestReward(
                      rewardType: reward.rewardType,
                      rewardId: reward.rewardId,
                      rewardName: reward.rewardName,
                      quantity: reward.quantity,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'item_crafted':
        final rows = await (_database.select(
          _database.itemCraftedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: ItemCraftedEventDetail(
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
            ),
        };

      case 'item_cooked':
        final rows = await (_database.select(
          _database.itemCookedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: ItemCookedEventDetail(
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
            ),
        };

      case 'monster_defeated':
        final details = await (_database.select(
          _database.monsterDefeatedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final drops = await (_database.select(
          _database.monsterDefeatedEventDrops,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final dropsByEvent = _groupByEventId(drops, (d) => d.gameEventId);
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: MonsterDefeatedEventDetail(
              monsterId: detail.monsterId,
              monsterName: detail.monsterName,
              floorLevel: detail.floorLevel,
              weapon: detail.weapon,
              weaponId: detail.weaponId,
              weaponLevel: detail.weaponLevel,
              drops: (dropsByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (drop) => LifeLogItemEntry(
                      itemId: drop.itemId,
                      itemName: drop.itemName,
                      quantity: drop.quantity,
                      quality: drop.quality,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'player_fainted':
        final details = await (_database.select(
          _database.playerFaintedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final lostItems = await (_database.select(
          _database.playerFaintedEventLostItems,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final lostByEvent = _groupByEventId(lostItems, (i) => i.gameEventId);
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: PlayerFaintedEventDetail(
              floorLevel: detail.floorLevel,
              monsterId: detail.monsterId,
              monsterName: detail.monsterName,
              stamina: detail.stamina,
              health: detail.health,
              lostItems: (lostByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (item) => LifeLogItemEntry(
                      itemId: item.itemId,
                      itemName: item.itemName,
                      quantity: item.quantity,
                      quality: item.quality,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'milestone_event':
        final details = await (_database.select(
          _database.milestoneEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final rewards = await (_database.select(
          _database.milestoneEventRewards,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final rewardsByEvent = _groupByEventId(rewards, (r) => r.gameEventId);
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: MilestoneEventDetail(
              bundleId: detail.bundleId,
              bundleName: detail.bundleName,
              areaId: detail.areaId,
              areaName: detail.areaName,
              projectId: detail.projectId,
              projectName: detail.projectName,
              rewards: (rewardsByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (reward) => LifeLogMilestoneReward(
                      rewardType: reward.rewardType,
                      rewardId: reward.rewardId,
                      rewardName: reward.rewardName,
                      quantity: reward.quantity,
                      quality: reward.quality,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'artisan_goods_harvest':
        final rows = await (_database.select(
          _database.artisanGoodsHarvestEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: ArtisanGoodsHarvestEventDetail(
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
              quality: row.quality,
              machineId: row.machineId,
              machineName: row.machineName,
            ),
        };

      case 'animal_petted':
        final rows = await (_database.select(
          _database.animalPettedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: AnimalPettedEventDetail(
              animalTypeId: row.animalTypeId,
              animalTypeName: row.animalTypeName,
              animalName: row.animalName,
              animalUniqueId: row.animalUniqueId,
              friendshipBefore: row.friendshipBefore,
              friendshipAfter: row.friendshipAfter,
            ),
        };

      case 'animal_produce_collected':
        final rows = await (_database.select(
          _database.animalProduceCollectedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: AnimalProduceCollectedEventDetail(
              itemId: row.itemId,
              itemName: row.itemName,
              quantity: row.quantity,
              quality: row.quality,
              animalTypeId: row.animalTypeId,
              animalTypeName: row.animalTypeName,
              animalName: row.animalName,
              animalUniqueId: row.animalUniqueId,
            ),
        };

      case 'skill_level_up':
        final rows = await (_database.select(
          _database.skillLevelUpEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: SkillLevelUpEventDetail(
              skillId: row.skillId,
              skillName: row.skillName,
              levelBefore: row.levelBefore,
              levelAfter: row.levelAfter,
              professionId: row.professionId,
              professionName: row.professionName,
            ),
        };

      case 'bomb_exploded':
        final details = await (_database.select(
          _database.bombExplosionEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final destroyed = await (_database.select(
          _database.bombExplosionEventDestroyedObjects,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final drops = await (_database.select(
          _database.bombExplosionEventDrops,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        final destroyedByEvent = _groupByEventId(
          destroyed,
          (d) => d.gameEventId,
        );
        final dropsByEvent = _groupByEventId(drops, (d) => d.gameEventId);
        return <int, LifeLogEventDetail>{
          for (final detail in details)
            detail.gameEventId: BombExplodedEventDetail(
              bombId: detail.bombId,
              bombName: detail.bombName,
              radius: detail.radius,
              destroyedObjects:
                  (destroyedByEvent[detail.gameEventId] ?? const [])
                      .map(
                        (object) => LifeLogDestroyedObject(
                          targetType: object.targetType,
                          targetId: object.targetId,
                          targetName: object.targetName,
                          quantity: object.quantity,
                        ),
                      )
                      .toList(),
              drops: (dropsByEvent[detail.gameEventId] ?? const [])
                  .map(
                    (drop) => LifeLogItemEntry(
                      itemId: drop.itemId,
                      itemName: drop.itemName,
                      quantity: drop.quantity,
                    ),
                  )
                  .toList(),
            ),
        };

      case 'npc_gift':
        final rows = await (_database.select(
          _database.npcGiftEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: NpcGiftEventDetail(
              npcId: row.npcId,
              npcName: row.npcName,
              itemId: row.itemId,
              itemName: row.itemName,
              quality: row.quality,
              reaction: row.reaction,
              responseText: row.responseText,
            ),
        };

      case 'npc_friendship_changed':
        final rows = await (_database.select(
          _database.npcFriendshipChangedEventDetails,
        )..where((t) => t.gameEventId.isIn(eventIds))).get();
        return <int, LifeLogEventDetail>{
          for (final row in rows)
            row.gameEventId: NpcFriendshipChangedEventDetail(
              npcId: row.npcId,
              npcName: row.npcName,
              friendshipBefore: row.friendshipBefore,
              friendshipAfter: row.friendshipAfter,
              friendshipChange: row.friendshipChange,
              changeReason: row.changeReason,
            ),
        };

      default:
        return const <int, LifeLogEventDetail>{};
    }
  }

  static Map<int, List<T>> _groupByEventId<T>(
    Iterable<T> items,
    int Function(T item) eventIdOf,
  ) {
    final Map<int, List<T>> grouped = <int, List<T>>{};
    for (final T item in items) {
      grouped.putIfAbsent(eventIdOf(item), () => <T>[]).add(item);
    }
    return grouped;
  }
}
