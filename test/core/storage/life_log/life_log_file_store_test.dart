import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_exception.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_store.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_schema.dart';

import '../../../helpers/life_log_test_fixture.dart';

void main() {
  late Directory tempDir;
  late Directory sourceDir;
  late Directory targetDir;
  late LifeLogFileStore store;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('life_log_store_');
    sourceDir = Directory('${tempDir.path}/source')..createSync();
    targetDir = Directory('${tempDir.path}/target')..createSync();
    store = LifeLogFileStore(directoryProvider: () async => targetDir);
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('未导入时 findExistingFile 返回 null', () async {
    expect(await store.findExistingFile(), isNull);
  });

  test('导入合法文件后复制到目标目录并可重复导入覆盖', () async {
    final String sourcePath = await createLifeLogFixtureFile(sourceDir);

    final File imported = await store.importFromFile(sourcePath);
    expect(
      imported.path,
      '${targetDir.path}${Platform.pathSeparator}$lifeLogDatabaseFileName',
    );
    expect(await imported.exists(), isTrue);

    final File? existing = await store.findExistingFile();
    expect(existing?.path, imported.path);

    // 再次导入（覆盖已有文件）仍应成功。
    final File importedAgain = await store.importFromFile(sourcePath);
    expect(importedAgain.existsSync(), isTrue);
  });

  test('导入非法文件抛出异常且不产生目标文件', () async {
    final File invalid = File('${sourceDir.path}/invalid.db');
    await invalid.writeAsString('invalid');

    await expectLater(
      store.importFromFile(invalid.path),
      throwsA(
        isA<LifeLogException>().having(
          (LifeLogException e) => e.code,
          'code',
          LifeLogErrorCode.invalidFile,
        ),
      ),
    );

    expect(await store.findExistingFile(), isNull);
    final File tempFile = File(
      '${targetDir.path}${Platform.pathSeparator}$lifeLogDatabaseFileName.tmp',
    );
    expect(await tempFile.exists(), isFalse);
  });

  test('源文件不存在时抛出 fileNotFound', () async {
    await expectLater(
      store.importFromFile('${sourceDir.path}/missing.db'),
      throwsA(
        isA<LifeLogException>().having(
          (LifeLogException e) => e.code,
          'code',
          LifeLogErrorCode.fileNotFound,
        ),
      ),
    );
  });

  test('删除已导入文件后 findExistingFile 返回 null', () async {
    final String sourcePath = await createLifeLogFixtureFile(sourceDir);
    await store.importFromFile(sourcePath);
    expect(await store.findExistingFile(), isNotNull);

    await store.deleteImportedFile();
    expect(await store.findExistingFile(), isNull);
  });
}
