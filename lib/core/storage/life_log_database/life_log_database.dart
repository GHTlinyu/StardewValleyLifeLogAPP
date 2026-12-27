import 'package:drift/drift.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/animal_petted.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/animal_produce_collected.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/artisan_goods_harvest.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/bomb_exploded.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/crop_fertilizing.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/crop_harvest.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/crop_planting.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/crop_watering.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/fish_caught.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/forage_collected.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/game_events.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/grass_planting.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/home_decoration.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/hoe_digging.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/item_cooked.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/item_crafted.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/item_purchased.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/item_sold.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/milestone_event.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/monster_defeated.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/museum_donation_event.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/npc_dialogue.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/npc_friendship_changed.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/npc_gift.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/npc_heart_event.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/ore_mined.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/phone_call.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/player_fainted.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/player_outfit_changed.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/quest_event.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/skill_level_up.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/trash_can_search.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/tree_chopped.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/tree_planting.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log_database/tables/tv_watched.dart';

part 'life_log_database.g.dart';

/// 外部导入的 `life_log.db` 只读数据库（表结构与 Mod 输出保持一致）。
///
/// 该数据库只用于读取外部文件，不执行 Drift 迁移；表定义用于强类型查询，
/// 实际打开/关闭方式见 `openLifeLogDatabase` / `closeLifeLogDatabase`。
@DriftDatabase(
  tables: <Type>[
    GameEvents,
    NpcDialogueEventDetails,
    HoeDiggingEventDetails,
    HoeDiggingEventDrops,
    ItemPurchasedEventDetails,
    ItemSoldEventDetails,
    TrashCanSearchEventDetails,
    CropPlantingEventDetails,
    CropWateringEventDetails,
    CropFertilizingEventDetails,
    TreePlantingEventDetails,
    GrassPlantingEventDetails,
    CropHarvestEventDetails,
    FishCaughtEventDetails,
    FishCaughtEventTreasures,
    ForageCollectedEventDetails,
    TreeChoppedEventDetails,
    TreeChoppedEventDrops,
    OreMinedEventDetails,
    OreMinedEventDrops,
    MuseumDonationEventDetails,
    MuseumDonationEventReward,
    QuestEventDetails,
    QuestEventRewards,
    ItemCraftedEventDetails,
    ItemCookedEventDetails,
    MonsterDefeatedEventDetails,
    MonsterDefeatedEventDrops,
    PlayerFaintedEventDetails,
    PlayerFaintedEventLostItems,
    MilestoneEventDetails,
    MilestoneEventRewards,
    ArtisanGoodsHarvestEventDetails,
    AnimalPettedEventDetails,
    AnimalProduceCollectedEventDetails,
    SkillLevelUpEventDetails,
    BombExplosionEventDetails,
    BombExplosionEventDestroyedObjects,
    BombExplosionEventDrops,
    NpcGiftEventDetails,
    NpcFriendshipChangedEventDetails,
    NpcHeartEventDetails,
    PlayerOutfitChangedEventDetails,
    TvWatchedEventDetails,
    HomeDecorationEventDetails,
    PhoneCallEventDetails,
  ],
)
class LifeLogDatabase extends _$LifeLogDatabase {
  /// 使用指定连接打开数据库。
  LifeLogDatabase(super.e);

  @override
  int get schemaVersion => 1;
}
