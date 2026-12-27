import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var incomingFileChannel: FlutterMethodChannel?
  private var pendingIncomingFilePath: String?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    guard let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "IncomingFileBridge") else {
      return
    }
    let channel = FlutterMethodChannel(
      name: "stardew_valley_life_log/incoming_file",
      binaryMessenger: registrar.messenger()
    )
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else {
        result(nil)
        return
      }
      switch call.method {
      case "getInitialFile":
        result(self.pendingIncomingFilePath)
        self.pendingIncomingFilePath = nil
      case "consumeIncomingFile":
        self.pendingIncomingFilePath = nil
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    incomingFileChannel = channel
    if let path = pendingIncomingFilePath {
      notifyFlutter(path: path)
    }
  }

  /// 处理其他应用通过“打开方式”传来的文件 URL。
  func handleIncomingFileURL(_ url: URL) {
    let didStartAccessing = url.startAccessingSecurityScopedResource()
    defer {
      if didStartAccessing {
        url.stopAccessingSecurityScopedResource()
      }
    }

    do {
      let directory = FileManager.default.temporaryDirectory
        .appendingPathComponent("incoming_life_log", isDirectory: true)
      try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
      let destination = directory.appendingPathComponent(
        "incoming_\(Int(Date().timeIntervalSince1970 * 1000)).db"
      )
      if FileManager.default.fileExists(atPath: destination.path) {
        try FileManager.default.removeItem(at: destination)
      }
      try FileManager.default.copyItem(at: url, to: destination)
      pendingIncomingFilePath = destination.path
      notifyFlutter(path: destination.path)
    } catch {
      // 复制失败时忽略；Dart 侧会保持当前状态。
    }
  }

  private func notifyFlutter(path: String) {
    guard let channel = incomingFileChannel else {
      return
    }
    channel.invokeMethod("onIncomingFile", arguments: path) { [weak self] result in
      guard let self = self else {
        return
      }
      // Dart 侧成功处理后 result 为 nil，此时清除暂存路径；
      // 若 Dart 尚未注册处理器（notImplemented）则保留，等待 getInitialFile 读取。
      if result == nil, self.pendingIncomingFilePath == path {
        self.pendingIncomingFilePath = nil
      }
    }
  }
}
