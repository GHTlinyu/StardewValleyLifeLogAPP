import 'package:stardew_valley_life_log_app/features/home/domain/errors/life_log_exception.dart';
import 'package:stardew_valley_life_log_app/l10n/app_localizations.dart';

/// 将 `life_log.db` 相关异常转换为本地化错误提示。
String lifeLogErrorMessage(AppLocalizations l10n, Object? error) {
  if (error is LifeLogException) {
    return switch (error.code) {
      LifeLogErrorCode.fileNotFound => l10n.lifeLogErrorFileNotFound,
      LifeLogErrorCode.invalidFile => l10n.lifeLogErrorInvalidFile,
      LifeLogErrorCode.incompatibleSchema =>
        l10n.lifeLogErrorIncompatibleSchema,
      LifeLogErrorCode.importFailed => l10n.lifeLogErrorImportFailed,
      LifeLogErrorCode.readFailed => l10n.lifeLogErrorReadFailed,
    };
  }
  return l10n.lifeLogErrorReadFailed;
}
