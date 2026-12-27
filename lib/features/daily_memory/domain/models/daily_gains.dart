/// 当日直接获得的物品（按物品名称合并数量）。
class DailyItemGain {
  const DailyItemGain({required this.name, required this.quantity});

  final String name;
  final int quantity;
}

/// 当日收获总结的结构化结果。
///
/// 购买物品产生的支出单独记录在 [spentGold] / [purchasedItemQuantity]，
/// 不计入 [items]、[saleGold] 或 [otherGold]。
class DailyGains {
  const DailyGains({
    this.items = const <DailyItemGain>[],
    this.saleGold = 0,
    this.soldItemQuantity = 0,
    this.saleCount = 0,
    this.otherGold = 0,
    this.spentGold = 0,
    this.purchasedItemQuantity = 0,
    this.purchaseCount = 0,
  });

  /// 直接获得的物品（不含购买、出售、赠送、捐赠、种植消耗的物品）。
  final List<DailyItemGain> items;

  /// 出售物品获得的金币。
  final int saleGold;
  final int soldItemQuantity;
  final int saleCount;

  /// 其他金币收入（当前为任务金币奖励）。
  final int otherGold;

  /// 购买物品产生的支出（不计入收获）。
  final int spentGold;
  final int purchasedItemQuantity;
  final int purchaseCount;

  int get totalItemQuantity =>
      items.fold<int>(0, (int sum, DailyItemGain item) => sum + item.quantity);

  bool get hasGains => items.isNotEmpty || saleGold > 0 || otherGold > 0;
}
