import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/daily_memory/domain/errors/daily_memory_exception.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 将每日记忆异常转换为本地化错误提示。
String dailyMemoryErrorMessage(AppLocalizations l10n, Object? error) {
  if (error is DailyMemoryException) {
    return switch (error.code) {
      DailyMemoryErrorCode.databaseUnavailable =>
        l10n.dailyMemoryErrorDatabaseUnavailable,
      DailyMemoryErrorCode.readFailed => l10n.dailyMemoryErrorReadFailed,
    };
  }
  return l10n.dailyMemoryErrorReadFailed;
}

/// 将游戏日期文本格式化为本地化日期；格式无法识别时原样返回。
String formatDailyMemoryGameDay(AppLocalizations l10n, String raw) {
  final StardewDate? date = parseStardewDate(raw);
  if (date == null) {
    return raw;
  }
  return l10n.dailyMemoryGameDay(
    date.year,
    _seasonLabel(l10n, date.season),
    date.day,
  );
}

/// 天气代码对应的本地化文案；未知或为空时返回 null。
String? dailyMemoryWeatherLabel(AppLocalizations l10n, String? weather) {
  return switch (weather) {
    'sunny' => l10n.weatherSunny,
    'rainy' => l10n.weatherRainy,
    'stormy' => l10n.weatherStormy,
    'snowy' => l10n.weatherSnowy,
    'windy' => l10n.weatherWindy,
    'green_rain' => l10n.weatherGreenRain,
    _ => null,
  };
}

String _seasonLabel(AppLocalizations l10n, StardewSeason season) {
  return switch (season) {
    StardewSeason.spring => l10n.seasonSpring,
    StardewSeason.summer => l10n.seasonSummer,
    StardewSeason.fall => l10n.seasonFall,
    StardewSeason.winter => l10n.seasonWinter,
  };
}
