import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 首页存档卡片弹窗中的回忆入口选项。
enum SaveMemoryOption { dailyMemory, seasonMemory }

/// 首页存档弹窗：选择进入「每日记忆」或「季节回忆」。
class SaveMemorySheet extends StatelessWidget {
  const SaveMemorySheet({super.key, required this.saveId});

  final String saveId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              l10n.homeMemorySheetTitle,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              saveId,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            _MemoryOptionTile(
              icon: Icons.auto_awesome_outlined,
              iconBackgroundColor: colorScheme.primaryContainer,
              iconColor: colorScheme.onPrimaryContainer,
              title: l10n.dailyMemoryTitle,
              subtitle: l10n.homeDailyMemorySubtitle,
              onTap: () =>
                  Navigator.of(context).pop(SaveMemoryOption.dailyMemory),
            ),
            const SizedBox(height: 10),
            _MemoryOptionTile(
              icon: Icons.eco_outlined,
              iconBackgroundColor: colorScheme.tertiaryContainer,
              iconColor: colorScheme.onTertiaryContainer,
              title: l10n.seasonMemoryTitle,
              subtitle: l10n.homeSeasonMemorySubtitle,
              onTap: () =>
                  Navigator.of(context).pop(SaveMemoryOption.seasonMemory),
            ),
          ],
        ),
      ),
    );
  }
}

class _MemoryOptionTile extends StatelessWidget {
  const _MemoryOptionTile({
    required this.icon,
    required this.iconBackgroundColor,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBackgroundColor;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: <Widget>[
              // 图标占位：后续可替换为游戏图片资源。
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconBackgroundColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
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
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
