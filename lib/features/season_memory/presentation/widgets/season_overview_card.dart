import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/utils/season_memory_copy.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';
import 'package:stardew_valley_life_log_app/shared/widgets/section_header.dart';

/// 季节数据总览卡片：季节概述、成长变化、季节印象三段自然语言总结。
class SeasonOverviewCard extends StatelessWidget {
  const SeasonOverviewCard({super.key, required this.overview});

  final SeasonOverviewCopy overview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SectionHeader(
          icon: Icons.insights_outlined,
          title: l10n.seasonOverviewTitle,
        ),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _OverviewBlock(
                  label: l10n.seasonOverviewActivity,
                  children: <Widget>[
                    Text(
                      overview.activity,
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600, height: 1.45),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _OverviewBlock(
                  label: l10n.seasonOverviewChanges,
                  children: overview.changes
                      .map((String change) => _BulletLine(text: change))
                      .toList(growable: false),
                ),
                const SizedBox(height: 16),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorScheme.tertiaryContainer.withValues(
                      alpha: 0.45,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: _OverviewBlock(
                      label: l10n.seasonOverviewImpression,
                      labelIcon: Icons.favorite_outline,
                      labelColor: colorScheme.tertiary,
                      children: <Widget>[
                        Text(
                          overview.impression,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(height: 1.45),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _OverviewBlock extends StatelessWidget {
  const _OverviewBlock({
    required this.label,
    required this.children,
    this.labelIcon,
    this.labelColor,
  });

  final String label;
  final List<Widget> children;
  final IconData? labelIcon;
  final Color? labelColor;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final Color effectiveColor = labelColor ?? colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            if (labelIcon != null) ...<Widget>[
              Icon(labelIcon, size: 16, color: effectiveColor),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: effectiveColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ...children,
      ],
    );
  }
}

class _BulletLine extends StatelessWidget {
  const _BulletLine({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Icon(
              Icons.circle,
              size: 5,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}
