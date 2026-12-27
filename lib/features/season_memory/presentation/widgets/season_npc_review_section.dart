import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/utils/season_memory_copy.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';
import 'package:stardew_valley_life_log_app/shared/widgets/section_header.dart';

/// NPC 关系回顾区块：互动概况、好感度增长最多与关系下降的村民。
class SeasonNpcReviewSection extends StatelessWidget {
  const SeasonNpcReviewSection({super.key, required this.review});

  final SeasonNpcReviewCopy review;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SectionHeader(
          icon: Icons.people_outline,
          title: l10n.seasonNpcSectionTitle,
        ),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer.withValues(
                      alpha: 0.45,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: <Widget>[
                        Icon(
                          Icons.forum_outlined,
                          size: 20,
                          color: colorScheme.onSecondaryContainer,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            review.summary,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  height: 1.45,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                _NpcGroup(
                  icon: Icons.trending_up,
                  color: colorScheme.primary,
                  title: review.growthTitle,
                  entries: review.growthEntries,
                  emptyText: review.growthEmpty,
                ),
                const Divider(height: 28),
                _NpcGroup(
                  icon: Icons.trending_down,
                  color: colorScheme.error,
                  title: review.declineTitle,
                  entries: review.declineEntries,
                  emptyText: review.declineEmpty,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _NpcGroup extends StatelessWidget {
  const _NpcGroup({
    required this.icon,
    required this.color,
    required this.title,
    required this.entries,
    required this.emptyText,
  });

  final IconData icon;
  final Color color;
  final String title;
  final List<SeasonNpcRankCopy> entries;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 6),
            Text(
              title,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (entries.isEmpty)
          Text(
            emptyText,
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          )
        else
          Column(
            children: entries
                .map(
                  (SeasonNpcRankCopy entry) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: <Widget>[
                        CircleAvatar(
                          radius: 14,
                          backgroundColor: colorScheme.surfaceContainerHighest,
                          child: Icon(
                            Icons.person_outline,
                            size: 16,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(entry.name, style: textTheme.bodyMedium),
                        ),
                        Text(
                          entry.changeText,
                          style: textTheme.labelMedium?.copyWith(
                            color: color,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(growable: false),
          ),
      ],
    );
  }
}
