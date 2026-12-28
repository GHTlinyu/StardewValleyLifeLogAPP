import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/models/life_log_save_summary.dart';
import 'package:stardew_valley_life_log_app/features/home/utils/save_time_format.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 存档卡片：以书籍封面样式展示存档 ID 及第一条事件的游戏时间、现实时间。
class LifeLogSaveCard extends StatelessWidget {
  const LifeLogSaveCard({super.key, required this.save, this.onTap});

  final LifeLogSaveSummary save;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final AppLocalizations l10n = AppLocalizations.of(context);
    final Color onContainer = colorScheme.onPrimaryContainer;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: onTap,
        child: Ink(
          color: colorScheme.primaryContainer,
          child: Row(
            children: <Widget>[
              Container(
                width: 12,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  border: Border(
                    right: BorderSide(
                      color: colorScheme.onPrimary.withValues(alpha: 0.2),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Icon(
                              Icons.menu_book_outlined,
                              color: onContainer,
                            ),
                          ),
                          if (onTap != null)
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: onContainer.withValues(alpha: 0.6),
                            ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        l10n.labelSaveId,
                        style: textTheme.labelMedium?.copyWith(
                          color: onContainer.withValues(alpha: 0.75),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        save.saveId,
                        style: textTheme.titleMedium?.copyWith(
                          color: onContainer,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      _TimeRow(
                        icon: Icons.schedule_outlined,
                        label: l10n.homeSaveGameTimeLabel,
                        value: formatSaveGameTime(l10n, save),
                        color: onContainer,
                      ),
                      const SizedBox(height: 4),
                      _TimeRow(
                        icon: Icons.access_time,
                        label: l10n.homeSaveRealTimeLabel,
                        value: formatSaveRealTime(save.firstOccurredAt),
                        color: onContainer,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimeRow extends StatelessWidget {
  const _TimeRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 14, color: color.withValues(alpha: 0.75)),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                label,
                style: textTheme.labelSmall?.copyWith(
                  color: color.withValues(alpha: 0.7),
                ),
              ),
              Text(
                value,
                style: textTheme.labelMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
