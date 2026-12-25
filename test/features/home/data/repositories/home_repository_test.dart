import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/database_provider.dart';
import 'package:stardew_valley_life_log_app/features/home/data/repositories/home_repository.dart';

void main() {
  test('homeRepositoryProvider 注入应用数据库实例', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        databaseConnectionProvider.overrideWithValue(NativeDatabase.memory()),
      ],
    );
    addTearDown(container.dispose);

    final HomeRepository repository = container.read(homeRepositoryProvider);
    expect(repository.database, same(container.read(appDatabaseProvider)));

    final rows = await repository.database
        .customSelect('SELECT 1 AS value')
        .get();
    expect(rows.single.data['value'], 1);
  });
}
