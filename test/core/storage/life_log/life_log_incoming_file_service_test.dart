import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/core/storage/life_log/life_log_incoming_file_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel channel = MethodChannel(
    LifeLogIncomingFileService.channelName,
  );

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getInitialFile 返回原生端暂存的路径', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
          if (call.method == 'getInitialFile') {
            return '/tmp/initial.db';
          }
          return null;
        });

    final LifeLogIncomingFileService service = LifeLogIncomingFileService();
    expect(await service.getInitialFile(), '/tmp/initial.db');
  });

  test('attach 后可接收原生端 onIncomingFile 调用', () async {
    final LifeLogIncomingFileService service = LifeLogIncomingFileService();
    String? receivedPath;
    service.attach((String path) async {
      receivedPath = path;
    });
    addTearDown(service.detach);

    final ByteData message = const StandardMethodCodec().encodeMethodCall(
      const MethodCall('onIncomingFile', '/tmp/shared.db'),
    );
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
          LifeLogIncomingFileService.channelName,
          message,
          (ByteData? data) {},
        );
    await Future<void>.delayed(Duration.zero);

    expect(receivedPath, '/tmp/shared.db');
  });
}
