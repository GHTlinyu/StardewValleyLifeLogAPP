import 'dart:io';

import 'package:drift/native.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/database/life_log_database.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_schema.dart';

/// 生成一份包含全部 27 种事件（含详情与子表数据）的测试用 `life_log.db`。
///
/// 返回生成的文件完整路径。
Future<String> createLifeLogFixtureFile(Directory directory) async {
  final File file = File(
    '${directory.path}${Platform.pathSeparator}$lifeLogDatabaseFileName',
  );
  if (await file.exists()) {
    await file.delete();
  }

  final LifeLogDatabase database = LifeLogDatabase(NativeDatabase(file));
  try {
    // 触发 Drift 打开并按 LifeLogDatabase 的表定义创建所有表。
    await database.customSelect('SELECT 1').get();

    int seconds = 0;
    Future<int> addEvent({
      required String eventType,
      required String category,
      String saveId = 'save_a',
    }) async {
      seconds++;
      final String occurredAt =
          '2026-01-01T08:00:${seconds.toString().padLeft(2, '0')}.000Z';
      await insertRow(database, 'game_events', <String, Object?>{
        'event_type': eventType,
        'category': category,
        'save_id': saveId,
        'game_day': '1 Spring Year 1',
        'game_time': '06:00',
        'occurred_at': occurredAt,
        'which_farm': 'Standard',
        'location_name': 'Farm',
        'tile_x': 10,
        'tile_y': 20,
      });
      final id = await database
          .customSelect('SELECT last_insert_rowid() AS id')
          .getSingle();
      return id.data['id'] as int;
    }

    // 1. npc_dialogue
    int id = await addEvent(eventType: 'npc_dialogue', category: 'social');
    await insertRow(database, 'npc_dialogue_event_details', <String, Object?>{
      'game_event_id': id,
      'npc_name': 'Abigail',
      'npc_display_name': '阿比盖尔',
      'dialogue_text': '今天天气不错。',
    });

    // 2. hoe_digging
    id = await addEvent(eventType: 'hoe_digging', category: 'tillage');
    await insertRow(database, 'hoe_digging_event_details', <String, Object?>{
      'game_event_id': id,
      'hoe_level': 2,
      'stamina_cost': 2.5,
      'is_charged': 1,
    });
    await insertRow(database, 'hoe_digging_event_drops', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)378',
      'item_name': '铜矿石',
      'quantity': 2,
      'quality': 0,
    });

    // 3. item_purchased
    id = await addEvent(eventType: 'item_purchased', category: 'economy');
    await insertRow(database, 'item_purchased_event_details', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)472',
      'item_name': '防风草种子',
      'quantity': 5,
      'quality': 0,
      'unit_price': 20,
      'total_price': 100,
      'shop_id': 'Pierre',
      'shop_name': '皮埃尔的杂货店',
    });

    // 4. item_sold
    id = await addEvent(eventType: 'item_sold', category: 'economy');
    await insertRow(database, 'item_sold_event_details', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)24',
      'item_name': '防风草',
      'quantity': 3,
      'quality': 0,
      'unit_price': 35,
      'total_price': 105,
      'channel': 'shipping_bin',
      'shop_id': null,
      'shop_name': null,
    });

    // 5. trash_can_search
    id = await addEvent(eventType: 'trash_can_search', category: 'exploration');
    await insertRow(
      database,
      'trash_can_search_event_details',
      <String, Object?>{
        'game_event_id': id,
        'trash_can_id': 'town_1',
        'item_id': '(O)168',
        'item_name': '垃圾',
        'quantity': 1,
        'quality': 0,
        'is_mega_success': 0,
        'is_double_mega_success': 1,
        'witness_npc_id': 'Lewis',
        'witness_npc_name': '刘易斯',
        'friendship_change': -25,
      },
    );

    // 6. crop_planting
    id = await addEvent(eventType: 'crop_planting', category: 'farming');
    await insertRow(database, 'crop_planting_event_details', <String, Object?>{
      'game_event_id': id,
      'seed_id': '(O)472',
      'seed_name': '防风草种子',
      'is_garden_pot': 0,
    });

    // 7. tree_planting
    id = await addEvent(eventType: 'tree_planting', category: 'farming');
    await insertRow(database, 'tree_planting_event_details', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)628',
      'item_name': '橡子',
      'is_garden_pot': 0,
    });

    // 8. grass_planting
    id = await addEvent(eventType: 'grass_planting', category: 'farming');
    await insertRow(database, 'grass_planting_event_details', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)297',
      'item_name': '草籽',
    });

    // 9. crop_harvest
    id = await addEvent(eventType: 'crop_harvest', category: 'farming');
    await insertRow(database, 'crop_harvest_event_details', <String, Object?>{
      'game_event_id': id,
      'harvest_type': 'crop',
      'item_id': '(O)24',
      'item_name': '防风草',
      'quantity': 2,
      'quality': 1,
    });

    // 10. fish_caught
    id = await addEvent(eventType: 'fish_caught', category: 'success');
    await insertRow(database, 'fish_caught_event_details', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)145',
      'item_name': '河豚',
      'quantity': 1,
      'quality': 2,
      'fish_size': 35,
      'is_perfect': 1,
      'has_treasure': 1,
      'duration_seconds': 12.5,
    });
    await insertRow(database, 'fish_caught_event_treasures', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)72',
      'item_name': '钻石',
      'quantity': 1,
      'quality': 0,
    });

    // 11. forage_collected
    id = await addEvent(eventType: 'forage_collected', category: 'foraging');
    await insertRow(
      database,
      'forage_collected_event_details',
      <String, Object?>{
        'game_event_id': id,
        'item_id': '(O)16',
        'item_name': '野山葵',
        'quantity': 1,
        'quality': 0,
      },
    );

    // 12. tree_chopped
    id = await addEvent(eventType: 'tree_chopped', category: 'tree');
    await insertRow(database, 'tree_chopped_event_details', <String, Object?>{
      'game_event_id': id,
      'tree_type': '野生树',
    });
    await insertRow(database, 'tree_chopped_event_drops', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)388',
      'item_name': '木材',
      'quantity': 5,
      'quality': 0,
    });

    // 13. ore_mined
    id = await addEvent(eventType: 'ore_mined', category: 'ore');
    await insertRow(database, 'ore_mined_event_details', <String, Object?>{
      'game_event_id': id,
      'stone_id': '751',
      'stone_type': '铜矿',
      'pickaxe_level': 1,
    });
    await insertRow(database, 'ore_mined_event_drops', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)378',
      'item_name': '铜矿石',
      'quantity': 2,
      'quality': 0,
    });

    // 14. museum_donation_event
    id = await addEvent(
      eventType: 'museum_donation_event',
      category: 'donation',
    );
    await insertRow(
      database,
      'museum_donation_event_details',
      <String, Object?>{
        'game_event_id': id,
        'item_id': '(O)96',
        'item_name': '矮人卷轴 I',
      },
    );
    await insertRow(database, 'museum_donation_event_reward', <String, Object?>{
      'game_event_id': id,
      'reward_id': 'museum_1',
      'reward_item_id': '(O)70',
      'reward_item_name': '瓷砖',
      'quantity': 1,
    });

    // 15. quest_event
    id = await addEvent(eventType: 'quest_event', category: 'daily');
    await insertRow(database, 'quest_event_details', <String, Object?>{
      'game_event_id': id,
      'quest_id': 'daily_1',
      'quest_name': '采集：防风草',
      'quest_description': '收集 1 个防风草。',
      'current_objective': '收集防风草 0/1',
      'npc_id': 'Lewis',
      'npc_name': '刘易斯',
      'status': 'completed',
    });
    await insertRow(database, 'quest_event_rewards', <String, Object?>{
      'game_event_id': id,
      'reward_type': 'money',
      'reward_id': null,
      'reward_name': '金币',
      'quantity': 100,
    });

    // 16. item_crafted
    id = await addEvent(eventType: 'item_crafted', category: 'backpack');
    await insertRow(database, 'item_crafted_event_details', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)286',
      'item_name': '樱桃炸弹',
      'quantity': 1,
    });

    // 17. item_cooked
    id = await addEvent(eventType: 'item_cooked', category: 'kitchen');
    await insertRow(database, 'item_cooked_event_details', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)213',
      'item_name': '炸鱿鱼',
      'quantity': 1,
    });

    // 18. monster_defeated
    id = await addEvent(eventType: 'monster_defeated', category: 'cave');
    await insertRow(
      database,
      'monster_defeated_event_details',
      <String, Object?>{
        'game_event_id': id,
        'monster_id': 'Green Slime',
        'monster_name': '绿色史莱姆',
        'floor_level': 5,
        'weapon': '生锈的剑',
        'weapon_id': '(W)1',
        'weapon_level': 0,
      },
    );
    await insertRow(database, 'monster_defeated_event_drops', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)766',
      'item_name': '史莱姆泥',
      'quantity': 1,
      'quality': 0,
    });

    // 19. player_fainted
    id = await addEvent(
      eventType: 'player_fainted',
      category: 'exhausted',
      saveId: 'save_b',
    );
    await insertRow(database, 'player_fainted_event_details', <String, Object?>{
      'game_event_id': id,
      'floor_level': null,
      'monster_id': null,
      'monster_name': null,
      'stamina': -5.0,
      'health': 0,
    });
    await insertRow(
      database,
      'player_fainted_event_lost_items',
      <String, Object?>{
        'game_event_id': id,
        'item_id': '(O)GoldCoin',
        'item_name': '金币',
        'quantity': 50,
        'quality': 0,
      },
    );

    // 20. milestone_event
    id = await addEvent(
      eventType: 'milestone_event',
      category: 'community_center',
    );
    await insertRow(database, 'milestone_event_details', <String, Object?>{
      'game_event_id': id,
      'bundle_id': 1,
      'bundle_name': '春季作物收集包',
      'area_id': 0,
      'area_name': '茶水间',
      'project_id': null,
      'project_name': null,
    });
    await insertRow(database, 'milestone_event_rewards', <String, Object?>{
      'game_event_id': id,
      'reward_type': 'item',
      'reward_id': '(O)455',
      'reward_name': '花椰菜种子',
      'quantity': 1,
      'quality': 0,
    });

    // 21. artisan_goods_harvest
    id = await addEvent(
      eventType: 'artisan_goods_harvest',
      category: 'artisan_goods',
    );
    await insertRow(
      database,
      'artisan_goods_harvest_event_details',
      <String, Object?>{
        'game_event_id': id,
        'item_id': '(O)426',
        'item_name': '山羊奶酪',
        'quantity': 1,
        'quality': 1,
        'machine_id': '(BC)Cheese Press',
        'machine_name': '奶酪机',
      },
    );

    // 22. animal_petted
    id = await addEvent(eventType: 'animal_petted', category: 'farm_animal');
    await insertRow(database, 'animal_petted_event_details', <String, Object?>{
      'game_event_id': id,
      'animal_type_id': 'White Chicken',
      'animal_type_name': '白色小鸡',
      'animal_name': '小黑',
      'animal_unique_id': '1',
      'friendship_before': 10,
      'friendship_after': 20,
    });

    // 23. animal_produce_collected
    id = await addEvent(
      eventType: 'animal_produce_collected',
      category: 'farm_animal',
    );
    await insertRow(
      database,
      'animal_produce_collected_event_details',
      <String, Object?>{
        'game_event_id': id,
        'item_id': '(O)176',
        'item_name': '鸡蛋',
        'quantity': 1,
        'quality': 0,
        'animal_type_id': 'White Chicken',
        'animal_type_name': '白色小鸡',
        'animal_name': '小黑',
        'animal_unique_id': '1',
      },
    );

    // 24. skill_level_up
    id = await addEvent(eventType: 'skill_level_up', category: 'farming');
    await insertRow(database, 'skill_level_up_event_details', <String, Object?>{
      'game_event_id': id,
      'skill_id': '0',
      'skill_name': '耕种',
      'level_before': 0,
      'level_after': 1,
      'profession_id': null,
      'profession_name': null,
    });

    // 25. bomb_exploded
    id = await addEvent(eventType: 'bomb_exploded', category: 'bomb');
    await insertRow(database, 'bomb_explosion_event_details', <String, Object?>{
      'game_event_id': id,
      'bomb_id': '(O)287',
      'bomb_name': '炸弹',
      'radius': 5,
    });
    await insertRow(
      database,
      'bomb_explosion_event_destroyed_objects',
      <String, Object?>{
        'game_event_id': id,
        'target_type': 'object',
        'target_id': '(O)330',
        'target_name': '石头',
        'quantity': 3,
      },
    );
    await insertRow(database, 'bomb_explosion_event_drops', <String, Object?>{
      'game_event_id': id,
      'item_id': '(O)390',
      'item_name': '石头',
      'quantity': 3,
    });

    // 26. npc_gift
    id = await addEvent(eventType: 'npc_gift', category: 'social');
    await insertRow(database, 'npc_gift_event_details', <String, Object?>{
      'game_event_id': id,
      'npc_id': 'Abigail',
      'npc_name': '阿比盖尔',
      'item_id': '(O)78',
      'item_name': '石英',
      'quality': 0,
      'reaction': 'love',
      'response_text': '哇，这个太棒了！',
    });

    // 27. npc_friendship_changed
    id = await addEvent(
      eventType: 'npc_friendship_changed',
      category: 'social',
    );
    await insertRow(
      database,
      'npc_friendship_changed_event_details',
      <String, Object?>{
        'game_event_id': id,
        'npc_id': 'Abigail',
        'npc_name': '阿比盖尔',
        'friendship_before': 20,
        'friendship_after': 45,
        'friendship_change': 25,
        'change_reason': 'talk',
      },
    );

    // 详情缺失的事件（已知类型但没有详情表记录）。
    await addEvent(eventType: 'npc_dialogue', category: 'social');

    // 未知事件类型（用于容错测试）。
    await addEvent(eventType: 'unknown_future_event', category: 'unknown');
  } finally {
    await database.close();
  }

  return file.path;
}

/// 向指定表插入一行数据。
Future<void> insertRow(
  LifeLogDatabase database,
  String table,
  Map<String, Object?> values,
) {
  final String columns = values.keys.join(', ');
  final String placeholders = List<String>.filled(
    values.length,
    '?',
  ).join(', ');
  return database.customStatement(
    'INSERT INTO $table ($columns) VALUES ($placeholders)',
    values.values.toList(),
  );
}
