import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_domain_stats.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/utils/season_memory_copy.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';
import 'package:stardew_valley_life_log_app/shared/widgets/section_header.dart';

/// 「这个季节做了什么」区块：按六个生活领域展示统计指标。
class SeasonDomainsSection extends StatelessWidget {
  const SeasonDomainsSection({super.key, required this.domains});

  final List<SeasonDomainCopy> domains;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SectionHeader(
          icon: Icons.category_outlined,
          title: l10n.seasonDomainSectionTitle,
        ),
        const SizedBox(height: 8),
        Column(
          children: List<Widget>.generate(
            domains.length,
            (int index) => Padding(
              padding: EdgeInsets.only(
                bottom: index == domains.length - 1 ? 0 : 12,
              ),
              child: _DomainCard(domain: domains[index]),
            ),
            growable: false,
          ),
        ),
      ],
    );
  }
}

class _DomainCard extends StatelessWidget {
  const _DomainCard({required this.domain});

  final SeasonDomainCopy domain;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _iconForDomain(domain.domain),
                    size: 20,
                    color: colorScheme.onSecondaryContainer,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    domain.title,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (domain.metrics.isEmpty)
              Text(
                domain.emptyText,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: domain.metrics
                    .map(
                      (SeasonMetricCopy metric) => _MetricChip(metric: metric),
                    )
                    .toList(growable: false),
              ),
          ],
        ),
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.metric});

  final SeasonMetricCopy metric;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            metric.label,
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            metric.value,
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

IconData _iconForDomain(SeasonLifeDomain domain) {
  return switch (domain) {
    SeasonLifeDomain.farming => Icons.agriculture_outlined,
    SeasonLifeDomain.mining => Icons.terrain_outlined,
    SeasonLifeDomain.social => Icons.forum_outlined,
    SeasonLifeDomain.economy => Icons.account_balance_wallet_outlined,
    SeasonLifeDomain.exploration => Icons.explore_outlined,
    SeasonLifeDomain.growth => Icons.trending_up,
    SeasonLifeDomain.leisure => Icons.weekend_outlined,
  };
}
