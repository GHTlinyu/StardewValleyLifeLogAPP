import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_picker.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_store.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_import_service.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_incoming_file_service.dart';

/// 导入文件存储 Provider（应用私有目录）。
final Provider<LifeLogFileStore> lifeLogFileStoreProvider =
    Provider<LifeLogFileStore>((ref) => LifeLogFileStore());

/// 系统文件选择器 Provider。
final Provider<LifeLogFilePicker> lifeLogFilePickerProvider =
    Provider<LifeLogFilePicker>((ref) => const NativeLifeLogFilePicker());

/// 导入服务 Provider。
final Provider<LifeLogImportService> lifeLogImportServiceProvider =
    Provider<LifeLogImportService>((ref) {
      return LifeLogImportService(
        ref.watch(lifeLogFilePickerProvider),
        ref.watch(lifeLogFileStoreProvider),
      );
    });

/// 外部分享/打开文件接收服务 Provider。
final Provider<LifeLogIncomingFileService> lifeLogIncomingFileServiceProvider =
    Provider<LifeLogIncomingFileService>((ref) => LifeLogIncomingFileService());
