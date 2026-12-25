import 'dart:io';

import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_picker.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_store.dart';

/// 协调 `life_log.db` 的选择、导入与删除。
class LifeLogImportService {
  const LifeLogImportService(this.picker, this.store);

  final LifeLogFilePicker picker;
  final LifeLogFileStore store;

  /// 打开系统文件选择器，返回所选文件路径；取消时返回 null。
  Future<String?> pickFile() => picker.pickFile();

  /// 校验并导入指定路径的数据库文件（覆盖已有文件）。
  Future<File> importFromPath(String sourcePath) {
    return store.importFromFile(sourcePath);
  }

  /// 已导入的数据库文件，不存在时返回 null。
  Future<File?> findCurrentFile() => store.findExistingFile();

  /// 删除已导入的数据库文件。
  Future<void> deleteImportedFile() => store.deleteImportedFile();
}
