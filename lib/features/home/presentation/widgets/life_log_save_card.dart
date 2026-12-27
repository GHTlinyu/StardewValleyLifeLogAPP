import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 存档卡片：以书籍封面样式展示 `save_id`。
class LifeLogSaveCard extends StatelessWidget {
  const LifeLogSaveCard({super.key, required this.saveId, this.onTap});

  final String saveId;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final AppLocalizations l10n = AppLocalizations.of(context);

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
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Icon(
                              Icons.menu_book_outlined,
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                          if (onTap != null)
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: colorScheme.onPrimaryContainer.withValues(
                                alpha: 0.6,
                              ),
                            ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        l10n.labelSaveId,
                        style: textTheme.labelMedium?.copyWith(
                          color: colorScheme.onPrimaryContainer.withValues(
                            alpha: 0.75,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        saveId,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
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
