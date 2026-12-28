import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/models/life_log_save_summary.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/providers/life_log_controller_provider.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/widgets/life_log_save_card.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/widgets/save_memory_sheet.dart';
import 'package:stardew_valley_life_log_app/features/home/utils/life_log_localization.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';
import 'package:stardew_valley_life_log_app/shared/widgets/app_logo.dart';

/// 首页：展示导入的 `life_log.db` 中的存档列表。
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
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppLogo(size: 32, semanticLabel: l10n.appTitle),
            const SizedBox(width: 10),
            Text(l10n.homeTitle),
          ],
        ),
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
        showLogo: true,
        title: l10n.homeEmptyNoFileTitle,
        description: l10n.homeEmptyNoFileDescription,
        buttonLabel: l10n.homeImportButton,
        onPressed: importFile,
      );
    }

    final List<LifeLogSaveSummary> saves = state.saves;
    if (saves.isEmpty) {
      return _MessageView(
        showLogo: true,
        title: l10n.homeEmptyNoLogsTitle,
        description: l10n.homeEmptyNoLogsDescription,
        buttonLabel: l10n.homeImportButton,
        onPressed: importFile,
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 216,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: saves.length,
      itemBuilder: (BuildContext context, int index) {
        final LifeLogSaveSummary save = saves[index];
        return LifeLogSaveCard(
          save: save,
          onTap: () => _showMemoryOptions(context, save.saveId),
        );
      },
    );
  }

  Future<void> _showMemoryOptions(BuildContext context, String saveId) async {
    final SaveMemoryOption? option =
        await showModalBottomSheet<SaveMemoryOption>(
          context: context,
          showDragHandle: true,
          builder: (BuildContext sheetContext) =>
              SaveMemorySheet(saveId: saveId),
        );
    if (!context.mounted || option == null) {
      return;
    }
    final String routeName = switch (option) {
      SaveMemoryOption.dailyMemory => 'dailyMemory',
      SaveMemoryOption.seasonMemory => 'seasonMemory',
    };
    await context.pushNamed<void>(
      routeName,
      pathParameters: <String, String>{'saveId': saveId},
    );
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({
    this.icon,
    this.showLogo = false,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onPressed,
  });

  final IconData? icon;
  final bool showLogo;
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
            if (showLogo)
              const AppLogo(size: 96, borderRadius: 22)
            else
              Icon(icon ?? Icons.info_outline, size: 56),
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
