import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 每日记忆的日期切换条：前后一天切换 + 下拉选择任意有记录的日期。
class DailyDaySelector extends StatelessWidget {
  const DailyDaySelector({
    super.key,
    required this.gameDays,
    required this.selectedGameDay,
    required this.formatDay,
    required this.onSelected,
    required this.onPrevious,
    required this.onNext,
  });

  final List<String> gameDays;
  final String selectedGameDay;
  final String Function(String gameDay) formatDay;
  final ValueChanged<String> onSelected;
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
            tooltip: l10n.dailyMemoryPreviousDay,
            onPressed: onPrevious,
            icon: const Icon(Icons.chevron_left),
          ),
          Expanded(
            child: PopupMenuButton<String>(
              tooltip: l10n.dailyMemorySelectDay,
              initialValue: selectedGameDay,
              onSelected: onSelected,
              itemBuilder: (BuildContext context) => gameDays
                  .map(
                    (String day) => PopupMenuItem<String>(
                      value: day,
                      child: Row(
                        children: <Widget>[
                          Icon(
                            day == selectedGameDay
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(formatDay(day))),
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
                      Icons.calendar_today_outlined,
                      size: 18,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        formatDay(selectedGameDay),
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
            tooltip: l10n.dailyMemoryNextDay,
            onPressed: onNext,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
