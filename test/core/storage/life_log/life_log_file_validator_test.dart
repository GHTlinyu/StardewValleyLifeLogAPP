import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_exception.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_validator.dart';

import '../../../helpers/life_log_test_fixture.dart';

void main() {
  const LifeLogFileValidator validator = LifeLogFileValidator();
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('life_log_validator_');
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('合法 life_log.db 校验通过', () async {
    final String path = await createLifeLogFixtureFile(tempDir);
    await validator.validate(path);
  });

  test('文件不存在时抛出 fileNotFound', () async {
    await expectLater(
      validator.validate('${tempDir.path}/missing.db'),
      throwsA(
        isA<LifeLogException>().having(
          (LifeLogException e) => e.code,
          'code',
          LifeLogErrorCode.fileNotFound,
        ),
      ),
    );
  });

  test('非 SQLite 文件抛出 invalidFile', () async {
    final File file = File('${tempDir.path}/not_a_db.db');
    await file.writeAsString('this is not a sqlite database');
    await expectLater(
      validator.validate(file.path),
      throwsA(
        isA<LifeLogException>().having(
          (LifeLogException e) => e.code,
          'code',
          LifeLogErrorCode.invalidFile,
        ),
      ),
    );
  });

  test('缺少 game_events 表时抛出 incompatibleSchema', () async {
    final File file = File('${tempDir.path}/empty.db');
    final Database database = sqlite3.open(file.path);
    database.execute('CREATE TABLE other (id INTEGER)');
    database.close();

    await expectLater(
      validator.validate(file.path),
      throwsA(
        isA<LifeLogException>().having(
          (LifeLogException e) => e.code,
          'code',
          LifeLogErrorCode.incompatibleSchema,
        ),
      ),
    );
  });
}
