import 'package:flutter/material.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/utils/season_memory_copy.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';
import 'package:stardew_valley_life_log_app/shared/widgets/section_header.dart';

/// 季节重要时刻区块：按日期先后展示本季的情感亮点。
class SeasonHighlightsSection extends StatelessWidget {
  const SeasonHighlightsSection({super.key, required this.highlights});

  final List<SeasonHighlightCopy> highlights;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SectionHeader(
          icon: Icons.auto_awesome,
          title: l10n.seasonHighlightsSectionTitle,
        ),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: highlights.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: Text(
                      l10n.seasonHighlightsEmpty,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : Column(
                  children: List<Widget>.generate(
                    highlights.length,
                    (int index) => Column(
                      children: <Widget>[
                        _HighlightRow(highlight: highlights[index]),
                        if (index != highlights.length - 1)
                          const Divider(height: 1),
                      ],
                    ),
                    growable: false,
                  ),
                ),
        ),
      ],
    );
  }
}

class _HighlightRow extends StatelessWidget {
  const _HighlightRow({required this.highlight});

  final SeasonHighlightCopy highlight;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 76,
            child: Text(
              highlight.dateLabel,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(
              Icons.auto_awesome,
              size: 15,
              color: colorScheme.tertiary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              highlight.text,
              style: textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}
