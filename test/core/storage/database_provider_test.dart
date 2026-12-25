import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/app_database.dart';
import 'package:stardew_valley_life_log_app/core/storage/database_provider.dart';

void main() {
  test('appDatabaseProvider 可注入内存连接并执行查询', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        databaseConnectionProvider.overrideWithValue(NativeDatabase.memory()),
      ],
    );
    addTearDown(container.dispose);

    final AppDatabase database = container.read(appDatabaseProvider);
    final rows = await database.customSelect('SELECT 1 AS value').get();
    expect(rows.single.data['value'], 1);
  });
}
