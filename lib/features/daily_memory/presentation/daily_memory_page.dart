import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/presentation/providers/daily_memory_controller_provider.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/presentation/widgets/daily_day_selector.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/presentation/widgets/daily_harvest_card.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/presentation/widgets/daily_message_view.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/presentation/widgets/daily_overview_card.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/presentation/widgets/daily_timeline_section.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/utils/daily_memory_copy.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/utils/daily_memory_localization.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 每日记忆页面：顶部每日概览 + 中间生活时间轴 + 底部当日收获总结。
class DailyMemoryPage extends ConsumerWidget {
  const DailyMemoryPage({super.key, required this.saveId});

  final String saveId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final provider = dailyMemoryControllerProvider(saveId);
    final AsyncValue<DailyMemoryState> state = ref.watch(provider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.dailyMemoryTitle)),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) => DailyMessageView(
          icon: Icons.error_outline,
          title: l10n.dailyMemoryLoadErrorTitle,
          description: dailyMemoryErrorMessage(l10n, error),
          buttonLabel: l10n.dailyMemoryRetry,
          buttonIcon: Icons.refresh,
          onPressed: () => ref.invalidate(provider),
        ),
        data: (DailyMemoryState value) {
          if (value.isEmpty) {
            return DailyMessageView(
              icon: Icons.article_outlined,
              title: l10n.dailyMemoryEmptySaveTitle,
              description: l10n.dailyMemoryEmptySaveDescription,
            );
          }
          return _DailyMemoryBody(
            state: value,
            onSelectDay: (String gameDay) =>
                ref.read(provider.notifier).selectDay(gameDay),
          );
        },
      ),
    );
  }
}

class _DailyMemoryBody extends StatelessWidget {
  const _DailyMemoryBody({required this.state, required this.onSelectDay});

  final DailyMemoryState state;
  final ValueChanged<String> onSelectDay;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final DailyMemoryCopy copy = DailyMemoryCopy(l10n);
    final int index = state.selectedIndex;
    final String? olderDay = index >= 0 && index + 1 < state.gameDays.length
        ? state.gameDays[index + 1]
        : null;
    final String? newerDay = index > 0 ? state.gameDays[index - 1] : null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        DailyDaySelector(
          gameDays: state.gameDays,
          selectedGameDay: state.selectedGameDay,
          formatDay: (String gameDay) =>
              formatDailyMemoryGameDay(l10n, gameDay),
          onSelected: onSelectDay,
          onPrevious: olderDay == null ? null : () => onSelectDay(olderDay),
          onNext: newerDay == null ? null : () => onSelectDay(newerDay),
        ),
        const SizedBox(height: 16),
        DailyOverviewCard(
          overview: copy.buildOverview(state.report),
          weatherLabel: dailyMemoryWeatherLabel(l10n, state.report.weather),
          weatherCode: state.report.weather,
        ),
        const SizedBox(height: 20),
        DailyTimelineSection(nodes: state.report.timeline, copy: copy),
        const SizedBox(height: 20),
        DailyHarvestCard(gains: state.report.gains, copy: copy),
      ],
    );
  }
}
