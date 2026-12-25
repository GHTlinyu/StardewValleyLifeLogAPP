import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_picker.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_store.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_import_service.dart';

import '../../../helpers/life_log_test_fixture.dart';

class _FakePicker implements LifeLogFilePicker {
  _FakePicker(this.result);

  String? result;

  @override
  Future<String?> pickFile() async => result;
}

void main() {
  late Directory tempDir;
  late Directory sourceDir;
  late Directory targetDir;
  late _FakePicker picker;
  late LifeLogImportService service;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('life_log_import_');
    sourceDir = Directory('${tempDir.path}/source')..createSync();
    targetDir = Directory('${tempDir.path}/target')..createSync();
    picker = _FakePicker(null);
    service = LifeLogImportService(
      picker,
      LifeLogFileStore(directoryProvider: () async => targetDir),
    );
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('pickFile 透传选择结果', () async {
    picker.result = '/tmp/some.db';
    expect(await service.pickFile(), '/tmp/some.db');
  });

  test('importFromPath 导入并可通过 findCurrentFile 找到', () async {
    final String sourcePath = await createLifeLogFixtureFile(sourceDir);
    final File imported = await service.importFromPath(sourcePath);
    expect(imported.existsSync(), isTrue);

    final File? current = await service.findCurrentFile();
    expect(current?.path, imported.path);
  });

  test('deleteImportedFile 删除当前文件', () async {
    final String sourcePath = await createLifeLogFixtureFile(sourceDir);
    await service.importFromPath(sourcePath);

    await service.deleteImportedFile();
    expect(await service.findCurrentFile(), isNull);
  });
}
