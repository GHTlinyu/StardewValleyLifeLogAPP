import 'package:file_picker/file_picker.dart';
import 'package:stardew_valley_life_log_app/features/home/domain/errors/life_log_exception.dart';

/// 选择 `life_log.db` 文件的能力抽象，便于测试替换。
abstract interface class LifeLogFilePicker {
  /// 返回所选文件的本地路径；用户取消时返回 null。
  Future<String?> pickFile();
}

/// 基于 `file_picker` 的系统文件选择器实现。
class NativeLifeLogFilePicker implements LifeLogFilePicker {
  const NativeLifeLogFilePicker();

  @override
  Future<String?> pickFile() async {
    try {
      final PlatformFile? file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const <String>['db'],
      );
      return file?.path;
    } catch (error) {
      throw LifeLogException(LifeLogErrorCode.importFailed, details: error);
    }
  }
}
