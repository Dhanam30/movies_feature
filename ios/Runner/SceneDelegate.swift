import UIKit
import Flutter

class SceneDelegate: FlutterSceneDelegate {

    var flutterEngine: FlutterEngine?

    override func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {

        guard let windowScene = scene as? UIWindowScene else { return }

        flutterEngine = FlutterEngine(name: "my_engine")

        flutterEngine?.run()

        let flutterViewController = FlutterViewController(
            engine: flutterEngine!,
            nibName: nil,
            bundle: nil
        )

        // ✅ METHOD CHANNEL
        let channel = FlutterMethodChannel(
            name: "movie_channel",
            binaryMessenger: flutterViewController.binaryMessenger
        )

        channel.setMethodCallHandler { (call, result) in

            if call.method == "selected_movie" {

                print("IOS RECEIVED MOVIE ✅")

                if let args = call.arguments as? [String: Any],
                   let title = args["title"] as? String {

                    DispatchQueue.main.async {
                        let vc = TrailerViewController()
                        vc.movieTitle = title
                        let navVC = UINavigationController(rootViewController: vc)
                        flutterViewController.present(navVC, animated: true)                    }
                }
            }
        }

        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = flutterViewController
        self.window = window
        window.makeKeyAndVisible()
    }
}
