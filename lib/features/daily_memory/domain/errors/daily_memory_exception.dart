/// 每日记忆数据读取错误码。
enum DailyMemoryErrorCode {
  /// 本地不存在已导入的 `life_log.db`。
  databaseUnavailable,

  /// 读取数据库内容失败。
  readFailed,
}

/// 每日记忆模块异常。
class DailyMemoryException implements Exception {
  const DailyMemoryException(this.code, {this.details});

  final DailyMemoryErrorCode code;
  final Object? details;

  @override
  String toString() => 'DailyMemoryException($code, details: $details)';
}
