import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:stardew_valley_life_log_app/app/theme/theme_mode_selector.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/life_log_localization.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/providers/life_log_controller_provider.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/widgets/life_log_event_card.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 首页：展示导入的 `life_log.db` 中的游戏日志。
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AsyncValue<LifeLogHomeState> state = ref.watch(
      lifeLogControllerProvider,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.homeImportAction,
            onPressed: state.isLoading
                ? null
                : () => ref
                      .read(lifeLogControllerProvider.notifier)
                      .pickAndImport(),
            icon: const Icon(Icons.file_open_outlined),
          ),
          IconButton(
            tooltip: l10n.homeGoToUser,
            onPressed: () => context.push('/user'),
            icon: const Icon(Icons.person_outline),
          ),
          const ThemeModeSelector(),
        ],
      ),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) => _MessageView(
          icon: Icons.error_outline,
          title: l10n.homeLoadErrorTitle,
          description: lifeLogErrorMessage(l10n, error),
          buttonLabel: l10n.homeImportButton,
          onPressed: () =>
              ref.read(lifeLogControllerProvider.notifier).pickAndImport(),
        ),
        data: (LifeLogHomeState value) => _buildData(context, ref, l10n, value),
      ),
    );
  }

  Widget _buildData(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    LifeLogHomeState state,
  ) {
    Future<void> importFile() =>
        ref.read(lifeLogControllerProvider.notifier).pickAndImport();

    if (!state.hasFile) {
      return _MessageView(
        icon: Icons.file_open_outlined,
        title: l10n.homeEmptyNoFileTitle,
        description: l10n.homeEmptyNoFileDescription,
        buttonLabel: l10n.homeImportButton,
        onPressed: importFile,
      );
    }

    if (state.events.isEmpty) {
      return _MessageView(
        icon: Icons.article_outlined,
        title: l10n.homeEmptyNoLogsTitle,
        description: l10n.homeEmptyNoLogsDescription,
        buttonLabel: l10n.homeImportButton,
        onPressed: importFile,
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: state.events.length,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(height: 8),
      itemBuilder: (BuildContext context, int index) =>
          LifeLogEventCard(event: state.events[index]),
    );
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({
    required this.icon,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String description;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(icon, size: 56),
            const SizedBox(height: 16),
            Text(
              title,
              style: textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onPressed,
              icon: const Icon(Icons.file_open_outlined),
              label: Text(buttonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
