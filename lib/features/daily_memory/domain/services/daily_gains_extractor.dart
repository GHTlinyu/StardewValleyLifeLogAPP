import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_event_details.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_gains.dart';

/// 提取当日收获：区分直接获得的物品、出售金币、其他金币收入与购买支出。
///
/// 统计口径：
/// - 计入直接物品：收获、采集、钓鱼（成功）及宝箱、挖掘/砍伐/采矿/战斗/炸弹掉落、
///   翻垃圾桶所得、动物产物、手工制品、制作/烹饪产物、任务/博物馆/里程碑物品奖励；
/// - 计入金币：出售物品所得、任务金币奖励；
/// - 单独记录但不计入收获：购买物品的支出与购买数量。
/// - 不计入收获：购买、赠送 NPC 的礼物、博物馆捐赠品、种植消耗的种子/树苗等。
DailyGains extractDailyGains(List<DailyEvent> events) {
  final Map<String, int> itemQuantities = <String, int>{};
  int saleGold = 0;
  int soldItemQuantity = 0;
  int saleCount = 0;
  int otherGold = 0;
  int spentGold = 0;
  int purchasedItemQuantity = 0;
  int purchaseCount = 0;

  void addItem(String? name, int quantity) {
    if (name == null || quantity <= 0) {
      return;
    }
    final String trimmed = name.trim();
    if (trimmed.isEmpty) {
      return;
    }
    itemQuantities.update(
      trimmed,
      (int current) => current + quantity,
      ifAbsent: () => quantity,
    );
  }

  void addStacks(List<ItemStack> stacks) {
    for (final ItemStack stack in stacks) {
      addItem(stack.itemName, stack.quantity);
    }
  }

  for (final DailyEvent event in events) {
    final DailyEventDetails? details = event.details;
    switch (event.eventType) {
      case 'crop_harvest':
      case 'forage_collected':
      case 'item_crafted':
      case 'item_cooked':
      case 'artisan_goods_harvest':
      case 'animal_produce_collected':
        if (details is ItemQuantityDetails) {
          addItem(details.itemName, details.quantity);
        }
      case 'trash_can_search':
        if (details is TrashSearchDetails) {
          addItem(details.itemName, details.quantity);
        }
      case 'fish_caught':
        if (event.category == 'success' && details is FishCaughtDetails) {
          addItem(details.itemName, details.quantity);
          addStacks(details.treasures);
        }
      case 'hoe_digging':
      case 'tree_chopped':
      case 'ore_mined':
      case 'monster_defeated':
      case 'bomb_exploded':
        if (details is DropsDetails) {
          addStacks(details.drops);
        }
      case 'museum_donation_event':
        if (details is MuseumDonationDetails) {
          addStacks(details.rewards);
        }
      case 'milestone_event':
        if (details is MilestoneDetails) {
          addStacks(details.itemRewards);
        }
      case 'quest_event':
        if (details is QuestDetails && details.status == 'completed') {
          for (final QuestReward reward in details.rewards) {
            if (reward.type == 'money') {
              otherGold += reward.quantity;
            } else if (reward.type == 'item') {
              addItem(reward.name, reward.quantity);
            }
          }
        }
      case 'item_sold':
        saleCount++;
        if (details is ItemFlowDetails) {
          saleGold += details.totalPrice;
          soldItemQuantity += details.quantity;
        }
      case 'item_purchased':
        purchaseCount++;
        if (details is ItemFlowDetails) {
          spentGold += details.totalPrice;
          purchasedItemQuantity += details.quantity;
        }
    }
  }

  final List<DailyItemGain> items =
      itemQuantities.entries
          .map(
            (MapEntry<String, int> entry) =>
                DailyItemGain(name: entry.key, quantity: entry.value),
          )
          .toList()
        ..sort((DailyItemGain a, DailyItemGain b) {
          final int byQuantity = b.quantity.compareTo(a.quantity);
          return byQuantity != 0 ? byQuantity : a.name.compareTo(b.name);
        });

  return DailyGains(
    items: List.unmodifiable(items),
    saleGold: saleGold,
    soldItemQuantity: soldItemQuantity,
    saleCount: saleCount,
    otherGold: otherGold,
    spentGold: spentGold,
    purchasedItemQuantity: purchasedItemQuantity,
    purchaseCount: purchaseCount,
  );
}
