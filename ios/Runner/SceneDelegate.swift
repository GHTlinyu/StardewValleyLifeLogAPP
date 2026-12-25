import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {
  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    handleIncomingURLs(connectionOptions.urlContexts)
  }

  override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    super.scene(scene, openURLContexts: URLContexts)
    handleIncomingURLs(URLContexts)
  }

  private func handleIncomingURLs(_ urlContexts: Set<UIOpenURLContext>) {
    for context in urlContexts {
      let url = context.url
      guard url.isFileURL else {
        continue
      }
      (UIApplication.shared.delegate as? AppDelegate)?.handleIncomingFileURL(url)
    }
  }
}
