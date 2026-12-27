import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/models/daily_gains.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/presentation/widgets/daily_section_header.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/utils/daily_memory_copy.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 当日收获卡片：区分直接获得物品、出售金币、其他金币收入与购买支出。
class DailyHarvestCard extends StatelessWidget {
  const DailyHarvestCard({super.key, required this.gains, required this.copy});

  final DailyGains gains;
  final DailyMemoryCopy copy;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        DailySectionHeader(
          icon: Icons.inventory_2_outlined,
          title: l10n.dailyMemoryHarvestTitle,
        ),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Icon(
                      Icons.backpack_outlined,
                      size: 20,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.dailyMemoryDirectItems,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (gains.items.isNotEmpty)
                      _CountBadge(
                        label: l10n.dailyMemoryItemTotal(
                          gains.totalItemQuantity,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                if (gains.items.isEmpty)
                  Text(
                    l10n.dailyMemoryNoItems,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  )
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: gains.items
                        .map((DailyItemGain item) => _ItemChip(item: item))
                        .toList(growable: false),
                  ),
                const Divider(height: 28),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        child: _IncomeTile(
                          icon: Icons.sell_outlined,
                          label: l10n.dailyMemorySaleGold,
                          value: copy.goldText(gains.saleGold),
                          subtitle: gains.soldItemQuantity > 0
                              ? l10n.dailyMemorySoldItems(
                                  gains.soldItemQuantity,
                                )
                              : l10n.dailyMemoryNoSale,
                        ),
                      ),
                      if (gains.otherGold > 0) ...<Widget>[
                        const SizedBox(width: 12),
                        Expanded(
                          child: _IncomeTile(
                            icon: Icons.monetization_on_outlined,
                            label: l10n.dailyMemoryOtherGold,
                            value: copy.goldText(gains.otherGold),
                            subtitle: l10n.dailyMemoryOtherGoldNote,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (gains.spentGold > 0 || gains.purchasedItemQuantity > 0) ...[
                  const SizedBox(height: 12),
                  _ExpenseTile(
                    label: l10n.dailyMemorySpentGold,
                    value: gains.spentGold > 0
                        ? '-${copy.goldText(gains.spentGold)}'
                        : null,
                    subtitle: gains.purchasedItemQuantity > 0
                        ? l10n.dailyMemorySpentItems(
                            gains.purchasedItemQuantity,
                          )
                        : null,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.onSecondaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ItemChip extends StatelessWidget {
  const _ItemChip({required this.item});

  final DailyItemGain item;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '${item.name} ×${item.quantity}',
        style: textTheme.labelMedium?.copyWith(
          color: colorScheme.onSecondaryContainer,
        ),
      ),
    );
  }
}

class _IncomeTile extends StatelessWidget {
  const _IncomeTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.subtitle,
  });

  final IconData icon;
  final String label;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, size: 16, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpenseTile extends StatelessWidget {
  const _ExpenseTile({
    required this.label,
    required this.value,
    required this.subtitle,
  });

  final String label;
  final String? value;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.shopping_bag_outlined,
            size: 20,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (value != null)
            Text(
              value!,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }
}
