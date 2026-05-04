import Flutter
import UIKit
import FirebaseCore

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    GeneratedPluginRegistrant.register(with: self)
//     let controller = window?.rootViewController as! FlutterViewController
//         let channel = FlutterMethodChannel(name: "camera/sound", binaryMessenger: controller.binaryMessenger)
//
//         channel.setMethodCallHandler { (call, result) in
//             if call.method == "playShutterSound" {
//                 AudioServicesPlaySystemSound(1108) // Default iOS camera shutter sound
//                 result(nil)
//             } else {
//                 result(FlutterMethodNotImplemented)
//             }
//         }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
