import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/models/season_memory_report.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/presentation/providers/season_memory_controller_provider.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/presentation/widgets/season_domains_section.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/presentation/widgets/season_highlights_section.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/presentation/widgets/season_npc_review_section.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/presentation/widgets/season_overview_card.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/presentation/widgets/season_selector.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/utils/season_memory_copy.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/utils/season_memory_localization.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';
import 'package:stardew_valley_life_log_app/shared/widgets/message_view.dart';

/// 季节回忆页面：季节数据总览 + 这个季节做了什么 + 季节重要时刻 + NPC 关系回顾。
class SeasonMemoryPage extends ConsumerWidget {
  const SeasonMemoryPage({super.key, required this.saveId});

  final String saveId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final provider = seasonMemoryControllerProvider(saveId);
    final AsyncValue<SeasonMemoryState> state = ref.watch(provider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.seasonMemoryTitle)),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) => MessageView(
          icon: Icons.error_outline,
          title: l10n.seasonMemoryLoadErrorTitle,
          description: seasonMemoryErrorMessage(l10n, error),
          buttonLabel: l10n.seasonMemoryRetry,
          buttonIcon: Icons.refresh,
          onPressed: () => ref.invalidate(provider),
        ),
        data: (SeasonMemoryState value) {
          final StardewSeasonId? selectedSeason = value.selectedSeason;
          final SeasonMemoryReport? report = value.report;
          if (value.isEmpty || selectedSeason == null || report == null) {
            return MessageView(
              icon: Icons.article_outlined,
              title: l10n.seasonMemoryEmptyTitle,
              description: l10n.seasonMemoryEmptyDescription,
            );
          }
          return _SeasonMemoryBody(
            state: value,
            onSelectSeason: (StardewSeasonId season) =>
                ref.read(provider.notifier).selectSeason(season),
          );
        },
      ),
    );
  }
}

class _SeasonMemoryBody extends StatelessWidget {
  const _SeasonMemoryBody({required this.state, required this.onSelectSeason});

  final SeasonMemoryState state;
  final ValueChanged<StardewSeasonId> onSelectSeason;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final SeasonMemoryCopy copy = SeasonMemoryCopy(l10n);
    final SeasonMemoryReport report = state.report!;
    final StardewSeasonId selectedSeason = state.selectedSeason!;
    final int index = state.selectedIndex;
    final StardewSeasonId? olderSeason =
        index >= 0 && index + 1 < state.seasons.length
        ? state.seasons[index + 1]
        : null;
    final StardewSeasonId? newerSeason = index > 0
        ? state.seasons[index - 1]
        : null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        SeasonSelector(
          seasons: state.seasons,
          selectedSeason: selectedSeason,
          formatSeason: copy.formatSeason,
          onSelected: onSelectSeason,
          onPrevious: olderSeason == null
              ? null
              : () => onSelectSeason(olderSeason),
          onNext: newerSeason == null
              ? null
              : () => onSelectSeason(newerSeason),
        ),
        const SizedBox(height: 16),
        SeasonOverviewCard(overview: copy.buildOverview(report)),
        const SizedBox(height: 20),
        SeasonDomainsSection(domains: copy.buildDomains(report)),
        const SizedBox(height: 20),
        SeasonHighlightsSection(highlights: copy.buildHighlights(report)),
        const SizedBox(height: 20),
        SeasonNpcReviewSection(review: copy.buildNpcReview(report)),
      ],
    );
  }
}
