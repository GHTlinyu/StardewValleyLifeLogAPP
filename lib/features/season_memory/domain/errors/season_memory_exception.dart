/// 季节回忆数据读取错误码。
enum SeasonMemoryErrorCode {
  /// 本地不存在已导入的 `life_log.db`。
  databaseUnavailable,

  /// 读取数据库内容失败。
  readFailed,
}

/// 季节回忆模块异常。
class SeasonMemoryException implements Exception {
  const SeasonMemoryException(this.code, {this.details});

  final SeasonMemoryErrorCode code;
  final Object? details;

  @override
  String toString() => 'SeasonMemoryException($code, details: $details)';
}
