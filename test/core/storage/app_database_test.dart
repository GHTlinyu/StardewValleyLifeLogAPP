import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/app_database.dart';

void main() {
  test('可打开内存数据库并执行查询', () async {
    final AppDatabase database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    expect(database.schemaVersion, 1);
    final rows = await database.customSelect('SELECT 1 AS value').get();
    expect(rows.single.data['value'], 1);
  });
}
