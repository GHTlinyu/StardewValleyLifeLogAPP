/// `life_log.db` 导入/读取相关错误码。
enum LifeLogErrorCode {
  /// 文件不存在。
  fileNotFound,

  /// 不是可读取的 SQLite 数据库文件。
  invalidFile,

  /// SQLite 文件有效，但缺少 life_log 所需的表或字段。
  incompatibleSchema,

  /// 复制/替换导入文件失败。
  importFailed,

  /// 读取数据库内容失败。
  readFailed,
}

/// `life_log.db` 相关异常。
class LifeLogException implements Exception {
  const LifeLogException(this.code, {this.details});

  final LifeLogErrorCode code;

  /// 附加信息，例如缺少的表名、底层异常等。
  final Object? details;

  @override
  String toString() => 'LifeLogException($code, $details)';
}
