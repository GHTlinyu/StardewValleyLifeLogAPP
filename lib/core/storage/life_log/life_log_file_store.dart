import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_exception.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_validator.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_schema.dart';

/// 获取应用私有目录的函数，测试时可注入临时目录。
typedef LifeLogDirectoryProvider = Future<Directory> Function();

/// 管理导入到应用私有目录的 `life_log.db` 文件。
class LifeLogFileStore {
  LifeLogFileStore({
    LifeLogFileValidator? validator,
    LifeLogDirectoryProvider? directoryProvider,
  }) : _validator = validator ?? const LifeLogFileValidator(),
       _directoryProvider =
           directoryProvider ?? getApplicationDocumentsDirectory;

  final LifeLogFileValidator _validator;
  final LifeLogDirectoryProvider _directoryProvider;

  /// 导入后的目标文件路径（应用私有目录下 `life_log.db`）。
  Future<File> targetFile() async {
    final Directory directory = await _directoryProvider();
    return File(
      '${directory.path}${Platform.pathSeparator}$lifeLogDatabaseFileName',
    );
  }

  /// 若已导入过数据库文件则返回该文件，否则返回 null。
  Future<File?> findExistingFile() async {
    final File file = await targetFile();
    return await file.exists() ? file : null;
  }

  /// 校验 [sourcePath] 并复制为应用私有目录下的 `life_log.db`（覆盖旧文件）。
  Future<File> importFromFile(String sourcePath) async {
    final File source = File(sourcePath);
    if (!await source.exists()) {
      throw const LifeLogException(LifeLogErrorCode.fileNotFound);
    }
    await _validator.validate(sourcePath);

    final File target = await targetFile();
    final Directory directory = target.parent;
    final File temp = File('${target.path}.tmp');

    try {
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }
      if (await temp.exists()) {
        await temp.delete();
      }
      await source.copy(temp.path);
      await _validator.validate(temp.path);
      if (await target.exists()) {
        await target.delete();
      }
      await temp.rename(target.path);
      return target;
    } on LifeLogException {
      await _deleteIfExists(temp);
      rethrow;
    } catch (error) {
      await _deleteIfExists(temp);
      throw LifeLogException(LifeLogErrorCode.importFailed, details: error);
    }
  }

  /// 删除已导入的数据库文件（若存在）。
  Future<void> deleteImportedFile() async {
    final File file = await targetFile();
    await _deleteIfExists(file);
  }

  Future<void> _deleteIfExists(File file) async {
    if (await file.exists()) {
      await file.delete();
    }
  }
}
