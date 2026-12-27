import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/presentation/widgets/daily_section_header.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/utils/daily_memory_copy.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 每日概览卡片：活动概述、活动细节、重要时刻三段自然语言总结。
class DailyOverviewCard extends StatelessWidget {
  const DailyOverviewCard({
    super.key,
    required this.overview,
    required this.weatherLabel,
    required this.weatherCode,
  });

  final DailyOverviewCopy overview;
  final String? weatherLabel;
  final String? weatherCode;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        DailySectionHeader(
          icon: Icons.auto_awesome,
          title: l10n.dailyMemoryOverviewTitle,
          trailing: weatherLabel == null
              ? null
              : _WeatherChip(label: weatherLabel!, code: weatherCode),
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
                  label: l10n.dailyMemoryOverviewActivity,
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
                  label: l10n.dailyMemoryOverviewDetails,
                  children: overview.details
                      .map((String detail) => _BulletLine(text: detail))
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
                      label: l10n.dailyMemoryOverviewHighlights,
                      labelIcon: Icons.star_rounded,
                      labelColor: colorScheme.tertiary,
                      children: overview.highlights
                          .map(
                            (String highlight) =>
                                _HighlightLine(text: highlight),
                          )
                          .toList(growable: false),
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

class _HighlightLine extends StatelessWidget {
  const _HighlightLine({required this.text});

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
            padding: const EdgeInsets.only(top: 2),
            child: Icon(
              Icons.auto_awesome,
              size: 15,
              color: colorScheme.tertiary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: textTheme.bodyMedium?.copyWith(
                height: 1.45,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeatherChip extends StatelessWidget {
  const _WeatherChip({required this.label, required this.code});

  final String label;
  final String? code;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            _weatherIcon(code),
            size: 15,
            color: colorScheme.onSecondaryContainer,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

IconData _weatherIcon(String? code) {
  return switch (code) {
    'sunny' => Icons.wb_sunny_outlined,
    'rainy' => Icons.water_drop_outlined,
    'stormy' => Icons.thunderstorm_outlined,
    'snowy' => Icons.ac_unit,
    'windy' => Icons.air,
    'green_rain' => Icons.grain,
    _ => Icons.cloud_outlined,
  };
}
