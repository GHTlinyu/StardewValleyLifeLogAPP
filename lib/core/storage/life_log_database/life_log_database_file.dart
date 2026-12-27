import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// 应用私有目录中已导入的 `life_log.db` 文件名。
const String lifeLogDatabaseFileName = 'life_log.db';

/// 获取应用私有目录的函数，测试时可注入临时目录。
typedef LifeLogDirectoryProvider = Future<Directory> Function();

/// 应用私有目录中已导入的 `life_log.db` 文件（不保证文件已存在）。
Future<File> importedLifeLogDatabaseFile({
  LifeLogDirectoryProvider? directoryProvider,
}) async {
  final Directory directory =
      await (directoryProvider ?? getApplicationDocumentsDirectory)();
  return File(
    '${directory.path}${Platform.pathSeparator}$lifeLogDatabaseFileName',
  );
}
