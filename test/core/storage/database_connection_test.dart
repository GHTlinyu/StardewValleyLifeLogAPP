import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/database_connection.dart';

void main() {
  test('默认数据库文件名为 stardew_valley_life_log', () {
    expect(defaultDatabaseName, 'stardew_valley_life_log');
  });
}
