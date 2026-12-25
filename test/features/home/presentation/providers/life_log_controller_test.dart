import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_exception.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_picker.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_file_store.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_incoming_file_service.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_providers.dart';
import 'package:stardew_valley_life_log_app/features/home/presentation/providers/life_log_controller.dart';

import '../../../../helpers/life_log_test_fixture.dart';

class _FakePicker implements LifeLogFilePicker {
  String? result;
  Object? error;

  @override
  Future<String?> pickFile() async {
    if (error != null) {
      throw error!;
    }
    return result;
  }
}

class _FakeIncomingFileService extends LifeLogIncomingFileService {
  String? initialPath;
  Future<void> Function(String path)? onFile;

  @override
  Future<String?> getInitialFile() async => initialPath;

  @override
  void attach(Future<void> Function(String path) onFile) {
    this.onFile = onFile;
  }

  @override
  void detach() {
    onFile = null;
  }
}

void main() {
  late Directory tempDir;
  late Directory sourceDir;
  late Directory targetDir;
  late String fixturePath;
  late _FakePicker picker;
  late _FakeIncomingFileService incomingService;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('life_log_controller_');
    sourceDir = Directory('${tempDir.path}/source')..createSync();
    targetDir = Directory('${tempDir.path}/target')..createSync();
    fixturePath = await createLifeLogFixtureFile(sourceDir);
    picker = _FakePicker();
    incomingService = _FakeIncomingFileService();
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  ProviderContainer createContainer() {
    return ProviderContainer(
      overrides: [
        lifeLogFileStoreProvider.overrideWithValue(
          LifeLogFileStore(directoryProvider: () async => targetDir),
        ),
        lifeLogFilePickerProvider.overrideWithValue(picker),
        lifeLogIncomingFileServiceProvider.overrideWithValue(incomingService),
      ],
    );
  }

  test('未导入文件时返回空状态', () async {
    final ProviderContainer container = createContainer();
    addTearDown(container.dispose);

    final LifeLogHomeState state = await container.read(
      lifeLogControllerProvider.future,
    );
    expect(state.hasFile, isFalse);
    expect(state.events, isEmpty);
    expect(incomingService.onFile, isNotNull);
  });

  test('pickAndImport 导入文件并加载日志', () async {
    final ProviderContainer container = createContainer();
    addTearDown(container.dispose);
    await container.read(lifeLogControllerProvider.future);

    picker.result = fixturePath;
    await container.read(lifeLogControllerProvider.notifier).pickAndImport();

    final AsyncValue<LifeLogHomeState> asyncState = container.read(
      lifeLogControllerProvider,
    );
    expect(asyncState.hasError, isFalse);
    final LifeLogHomeState state = asyncState.requireValue;
    expect(state.hasFile, isTrue);
    expect(state.events, hasLength(29));
    expect(await File('${targetDir.path}/life_log.db').exists(), isTrue);
  });

  test('取消选择文件时保持原状态', () async {
    final ProviderContainer container = createContainer();
    addTearDown(container.dispose);
    await container.read(lifeLogControllerProvider.future);

    picker.result = null;
    await container.read(lifeLogControllerProvider.notifier).pickAndImport();

    final LifeLogHomeState state = container
        .read(lifeLogControllerProvider)
        .requireValue;
    expect(state.hasFile, isFalse);
  });

  test('冷启动时自动导入其他应用分享/打开的文件', () async {
    incomingService.initialPath = fixturePath;
    final ProviderContainer container = createContainer();
    addTearDown(container.dispose);

    final LifeLogHomeState state = await container.read(
      lifeLogControllerProvider.future,
    );
    expect(state.hasFile, isTrue);
    expect(state.events, hasLength(29));
  });

  test('运行中收到分享文件时重新导入', () async {
    final ProviderContainer container = createContainer();
    addTearDown(container.dispose);
    await container.read(lifeLogControllerProvider.future);

    await incomingService.onFile!(fixturePath);

    final LifeLogHomeState state = container
        .read(lifeLogControllerProvider)
        .requireValue;
    expect(state.hasFile, isTrue);
    expect(state.events, hasLength(29));
  });

  test('导入非法文件时进入错误状态', () async {
    final ProviderContainer container = createContainer();
    addTearDown(container.dispose);
    await container.read(lifeLogControllerProvider.future);

    final File invalidFile = File('${sourceDir.path}/invalid.db');
    await invalidFile.writeAsString('invalid');
    picker.result = invalidFile.path;
    await container.read(lifeLogControllerProvider.notifier).pickAndImport();

    final AsyncValue<LifeLogHomeState> asyncState = container.read(
      lifeLogControllerProvider,
    );
    expect(asyncState.hasError, isTrue);
    expect(
      asyncState.error,
      isA<LifeLogException>().having(
        (LifeLogException e) => e.code,
        'code',
        LifeLogErrorCode.invalidFile,
      ),
    );
  });
}
