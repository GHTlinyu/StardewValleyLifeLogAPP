import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/database/life_log_database.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_connection.dart';

import '../../../helpers/life_log_test_fixture.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('life_log_connection_');
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('可以只读打开并执行强类型查询', () async {
    final String path = await createLifeLogFixtureFile(tempDir);
    final LifeLogDatabase database = openLifeLogDatabaseReadOnly(path);
    addTearDown(database.close);

    final rows = await database.select(database.gameEvents).get();
    expect(rows, hasLength(29));
    expect(rows.first.eventType, isNotEmpty);
  });

  test('只读连接不能写入', () async {
    final String path = await createLifeLogFixtureFile(tempDir);
    final LifeLogDatabase database = openLifeLogDatabaseReadOnly(path);
    addTearDown(database.close);

    await expectLater(
      database.customStatement('CREATE TABLE should_fail (id INTEGER)'),
      throwsA(isA<SqliteException>()),
    );
  });
}
