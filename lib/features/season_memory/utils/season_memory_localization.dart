import 'package:stardew_valley_life_log_app/core/utils/stardew_calendar.dart';
import 'package:stardew_valley_life_log_app/features/season_memory/domain/errors/season_memory_exception.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 将季节回忆异常转换为本地化错误提示。
String seasonMemoryErrorMessage(AppLocalizations l10n, Object? error) {
  if (error is SeasonMemoryException) {
    return switch (error.code) {
      SeasonMemoryErrorCode.databaseUnavailable =>
        l10n.seasonMemoryErrorDatabaseUnavailable,
      SeasonMemoryErrorCode.readFailed => l10n.seasonMemoryErrorReadFailed,
    };
  }
  return l10n.seasonMemoryErrorReadFailed;
}

/// 季节枚举对应的本地化季节名。
String stardewSeasonLabel(AppLocalizations l10n, StardewSeason season) {
  return switch (season) {
    StardewSeason.spring => l10n.seasonSpring,
    StardewSeason.summer => l10n.seasonSummer,
    StardewSeason.fall => l10n.seasonFall,
    StardewSeason.winter => l10n.seasonWinter,
  };
}
