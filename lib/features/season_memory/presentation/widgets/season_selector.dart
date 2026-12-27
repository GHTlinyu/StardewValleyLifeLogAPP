import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 季节回忆的赛季切换条：上一季 / 下一季切换 + 下拉选择任意有记录的季节。
class SeasonSelector extends StatelessWidget {
  const SeasonSelector({
    super.key,
    required this.seasons,
    required this.selectedSeason,
    required this.formatSeason,
    required this.onSelected,
    required this.onPrevious,
    required this.onNext,
  });

  final List<StardewSeasonId> seasons;
  final StardewSeasonId selectedSeason;
  final String Function(StardewSeasonId season) formatSeason;
  final ValueChanged<StardewSeasonId> onSelected;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Row(
        children: <Widget>[
          IconButton(
            tooltip: l10n.seasonPrevious,
            onPressed: onPrevious,
            icon: const Icon(Icons.chevron_left),
          ),
          Expanded(
            child: PopupMenuButton<StardewSeasonId>(
              tooltip: l10n.seasonSelect,
              initialValue: selectedSeason,
              onSelected: onSelected,
              itemBuilder: (BuildContext context) => seasons
                  .map(
                    (StardewSeasonId season) => PopupMenuItem<StardewSeasonId>(
                      value: season,
                      child: Row(
                        children: <Widget>[
                          Icon(
                            season == selectedSeason
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(formatSeason(season))),
                        ],
                      ),
                    ),
                  )
                  .toList(growable: false),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Icon(
                      Icons.eco_outlined,
                      size: 18,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        formatSeason(selectedSeason),
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Icon(
                      Icons.arrow_drop_down,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.seasonNext,
            onPressed: onNext,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
