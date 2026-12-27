import 'package:flutter/services.dart';

/// 接收“其他应用分享/打开 .db 文件”时由原生端转交的文件路径。
class LifeLogIncomingFileService {
  LifeLogIncomingFileService({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(channelName);

  static const String channelName = 'stardew_valley_life_log/incoming_file';

  final MethodChannel _channel;

  /// 获取应用冷启动时原生端暂存的待导入文件路径。
  Future<String?> getInitialFile() async {
    try {
      return await _channel.invokeMethod<String>('getInitialFile');
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// 挂载监听：原生端收到新的待导入文件时调用 [onFile]。
  void attach(Future<void> Function(String path) onFile) {
    _channel.setMethodCallHandler((MethodCall call) async {
      if (call.method == 'onIncomingFile' && call.arguments is String) {
        await onFile(call.arguments as String);
        return null;
      }
      throw MissingPluginException('Unknown method: ${call.method}');
    });
  }

  /// 取消监听。
  void detach() {
    _channel.setMethodCallHandler(null);
  }
}
