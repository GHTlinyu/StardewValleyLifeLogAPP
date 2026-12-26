import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:stardew_valley_life_log_app/features/home/data/services/life_log_file_validator.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/errors/life_log_exception.dart';
import 'package:stardew_valley_life_log_app/features/home/utils/life_log_file_picker.dart';

const String _lifeLogFileName = 'life_log.db';

/// 获取应用私有目录的函数，测试时可注入临时目录。
typedef LifeLogDirectoryProvider = Future<Directory> Function();

/// `life_log.db` 文件导入服务：负责选择文件、校验、复制覆盖、查询与删除。
class LifeLogImportService {
  LifeLogImportService({
    LifeLogFilePicker? picker,
    LifeLogFileValidator? validator,
    LifeLogDirectoryProvider? directoryProvider,
  }) : _picker = picker ?? const NativeLifeLogFilePicker(),
       _validator = validator ?? const LifeLogFileValidator(),
       _directoryProvider =
           directoryProvider ?? getApplicationDocumentsDirectory;

  final LifeLogFilePicker _picker;
  final LifeLogFileValidator _validator;
  final LifeLogDirectoryProvider _directoryProvider;

  /// 打开系统文件选择器，返回所选文件路径；用户取消时返回 null。
  Future<String?> pickFile() => _picker.pickFile();

  /// 导入后的目标文件路径（应用私有目录下 `life_log.db`）。
  Future<File> targetFile() async {
    final Directory directory = await _directoryProvider();
    return File('${directory.path}${Platform.pathSeparator}$_lifeLogFileName');
  }

  /// 已导入的数据库文件，不存在时返回 null。
  Future<File?> findCurrentFile() async {
    final File file = await targetFile();
    return await file.exists() ? file : null;
  }

  /// 校验 [sourcePath] 并复制为应用私有目录下的 `life_log.db`（覆盖旧文件）。
  Future<File> importFromPath(String sourcePath) async {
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
