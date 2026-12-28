import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/models/life_log_save_summary.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 格式化存档第一条事件的游戏时间；无法解析日期时回退为原始文本。
String formatSaveGameTime(AppLocalizations l10n, LifeLogSaveSummary save) {
  final String rawDay = save.firstGameDay.trim();
  final String time = save.firstGameTime.trim();
  final StardewDate? date = parseStardewDate(rawDay);
  if (date == null) {
    return <String>[
      rawDay,
      time,
    ].where((String part) => part.isNotEmpty).join(' ');
  }
  return l10n.homeSaveGameTime(
    date.year,
    _seasonLabel(l10n, date.season),
    date.day,
    time,
  );
}

/// 格式化存档第一条事件的现实时间（展示到分钟）；无法识别时回退原始文本。
String formatSaveRealTime(String occurredAt) {
  final String raw = occurredAt.trim();
  if (raw.isEmpty) {
    return '-';
  }
  final RegExpMatch? match = _occurredAtPattern.firstMatch(raw);
  if (match == null) {
    return raw;
  }
  final String year = match.group(1)!.padLeft(4, '0');
  final String month = match.group(2)!.padLeft(2, '0');
  final String day = match.group(3)!.padLeft(2, '0');
  final String hour = match.group(4)!.padLeft(2, '0');
  final String minute = match.group(5)!.padLeft(2, '0');
  return '$year-$month-$day $hour:$minute';
}

final RegExp _occurredAtPattern = RegExp(
  r'^\s*(\d{4})-(\d{1,2})-(\d{1,2})[ T](\d{1,2}):(\d{2})',
);

String _seasonLabel(AppLocalizations l10n, StardewSeason season) {
  return switch (season) {
    StardewSeason.spring => l10n.seasonSpring,
    StardewSeason.summer => l10n.seasonSummer,
    StardewSeason.fall => l10n.seasonFall,
    StardewSeason.winter => l10n.seasonWinter,
  };
}
