import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/database/life_log_database.dart'
    show LifeLogDatabase;
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_connection.dart';
import 'package:stardew_valley_life_log_app/features/home/data/repositories/life_log_repository.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/entities/life_log_event_detail.dart';

import '../../../../helpers/life_log_test_fixture.dart';

void main() {
  late Directory tempDir;
  late LifeLogDatabase database;
  late LifeLogRepository repository;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('life_log_repository_');
    final String path = await createLifeLogFixtureFile(tempDir);
    database = openLifeLogDatabaseReadOnly(path);
    repository = LifeLogRepository(database);
  });

  tearDownAll(() async {
    await database.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('解析全部事件并按 occurred_at 倒序', () async {
    final List<LifeLogEvent> events = await repository.loadEvents();

    expect(events, hasLength(29));
    expect(events.where((e) => e.detail == null), hasLength(2));
    expect(events.where((e) => e.detail != null), hasLength(27));
    expect(events.where((e) => e.saveId == 'save_b'), hasLength(1));

    final List<LifeLogEvent> expectedOrder = <LifeLogEvent>[...events]
      ..sort((LifeLogEvent a, LifeLogEvent b) {
        final int occurred = (b.occurredAt ?? DateTime(0)).compareTo(
          a.occurredAt ?? DateTime(0),
        );
        return occurred != 0 ? occurred : b.id.compareTo(a.id);
      });
    expect(
      events.map((LifeLogEvent e) => e.id).toList(),
      expectedOrder.map((LifeLogEvent e) => e.id).toList(),
    );
  });

  test('27 种事件类型均映射到对应的详情模型', () async {
    final List<LifeLogEvent> events = await repository.loadEvents();
    final List<LifeLogEvent> detailEvents = events
        .where((LifeLogEvent e) => e.detail != null)
        .toList();

    final Map<String, Type> expectedDetailTypes = <String, Type>{
      'npc_dialogue': NpcDialogueEventDetail,
      'hoe_digging': HoeDiggingEventDetail,
      'item_purchased': ItemPurchasedEventDetail,
      'item_sold': ItemSoldEventDetail,
      'trash_can_search': TrashCanSearchEventDetail,
      'crop_planting': CropPlantingEventDetail,
      'tree_planting': TreePlantingEventDetail,
      'grass_planting': GrassPlantingEventDetail,
      'crop_harvest': CropHarvestEventDetail,
      'fish_caught': FishCaughtEventDetail,
      'forage_collected': ForageCollectedEventDetail,
      'tree_chopped': TreeChoppedEventDetail,
      'ore_mined': OreMinedEventDetail,
      'museum_donation_event': MuseumDonationEventDetail,
      'quest_event': QuestEventDetail,
      'item_crafted': ItemCraftedEventDetail,
      'item_cooked': ItemCookedEventDetail,
      'monster_defeated': MonsterDefeatedEventDetail,
      'player_fainted': PlayerFaintedEventDetail,
      'milestone_event': MilestoneEventDetail,
      'artisan_goods_harvest': ArtisanGoodsHarvestEventDetail,
      'animal_petted': AnimalPettedEventDetail,
      'animal_produce_collected': AnimalProduceCollectedEventDetail,
      'skill_level_up': SkillLevelUpEventDetail,
      'bomb_exploded': BombExplodedEventDetail,
      'npc_gift': NpcGiftEventDetail,
      'npc_friendship_changed': NpcFriendshipChangedEventDetail,
    };

    expect(detailEvents, hasLength(expectedDetailTypes.length));
    for (final MapEntry<String, Type> entry in expectedDetailTypes.entries) {
      final LifeLogEvent event = detailEvents.firstWhere(
        (LifeLogEvent e) => e.eventType == entry.key,
      );
      expect(event.detail.runtimeType, entry.value, reason: entry.key);
    }
  });

  test('详情与子表字段解析正确', () async {
    final List<LifeLogEvent> events = await repository.loadEvents();

    LifeLogEventDetail detailOf(String eventType) => events
        .firstWhere(
          (LifeLogEvent e) => e.eventType == eventType && e.detail != null,
        )
        .detail!;

    final NpcDialogueEventDetail npc =
        detailOf('npc_dialogue') as NpcDialogueEventDetail;
    expect(npc.npcDisplayName, '阿比盖尔');
    expect(npc.dialogueText, '今天天气不错。');

    final HoeDiggingEventDetail hoe =
        detailOf('hoe_digging') as HoeDiggingEventDetail;
    expect(hoe.hoeLevel, 2);
    expect(hoe.staminaCost, 2.5);
    expect(hoe.isCharged, isTrue);
    expect(hoe.drops, hasLength(1));
    expect(hoe.drops.single.itemName, '铜矿石');

    final FishCaughtEventDetail fish =
        detailOf('fish_caught') as FishCaughtEventDetail;
    expect(fish.isPerfect, isTrue);
    expect(fish.hasTreasure, isTrue);
    expect(fish.durationSeconds, 12.5);
    expect(fish.treasures.single.itemName, '钻石');

    final TrashCanSearchEventDetail trash =
        detailOf('trash_can_search') as TrashCanSearchEventDetail;
    expect(trash.isMegaSuccess, isFalse);
    expect(trash.isDoubleMegaSuccess, isTrue);
    expect(trash.friendshipChange, -25);

    final QuestEventDetail quest = detailOf('quest_event') as QuestEventDetail;
    expect(quest.status, 'completed');
    expect(quest.rewards.single.quantity, 100);

    final MilestoneEventDetail milestone =
        detailOf('milestone_event') as MilestoneEventDetail;
    expect(milestone.bundleName, '春季作物收集包');
    expect(milestone.rewards.single.rewardName, '花椰菜种子');

    final BombExplodedEventDetail bomb =
        detailOf('bomb_exploded') as BombExplodedEventDetail;
    expect(bomb.destroyedObjects.single.targetName, '石头');
    expect(bomb.drops.single.quantity, 3);

    final PlayerFaintedEventDetail fainted =
        detailOf('player_fainted') as PlayerFaintedEventDetail;
    expect(fainted.stamina, -5.0);
    expect(fainted.lostItems.single.itemId, '(O)GoldCoin');

    final NpcGiftEventDetail gift = detailOf('npc_gift') as NpcGiftEventDetail;
    expect(gift.reaction, 'love');
    expect(gift.responseText, '哇，这个太棒了！');

    final NpcFriendshipChangedEventDetail friendship =
        detailOf('npc_friendship_changed') as NpcFriendshipChangedEventDetail;
    expect(friendship.friendshipChange, 25);
    expect(friendship.changeReason, 'talk');

    final MonsterDefeatedEventDetail monster =
        detailOf('monster_defeated') as MonsterDefeatedEventDetail;
    expect(monster.monsterName, '绿色史莱姆');
    expect(monster.weapon, '生锈的剑');
    expect(monster.drops.single.itemName, '史莱姆泥');
  });
}
