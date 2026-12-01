import Flutter
import UIKit
import UserNotifications

/// Native iOS implementation of [CwAppBadger].
public class CwAppBadgerPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "com.coffeeweb/cw_app_badger",
      binaryMessenger: registrar.messenger()
    )
    let instance = CwAppBadgerPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    requestBadgeAuthorizationIfNeeded()

    switch call.method {
    case "updateBadgeCount":
      guard
        let args = call.arguments as? [String: Any],
        let count = args["count"] as? Int
      else {
        result(
          FlutterError(
            code: "bad_args",
            message: "Expected {count: int}",
            details: nil
          )
        )
        return
      }
      setApplicationBadgeCount(count, result: result)
    case "removeBadge":
      setApplicationBadgeCount(0, result: result)
    case "isAppBadgeSupported":
      result(true)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func requestBadgeAuthorizationIfNeeded() {
    if #available(iOS 10.0, *) {
      let center = UNUserNotificationCenter.current()
      center.requestAuthorization(options: [.alert, .badge, .sound]) { _, _ in }
    }
  }

  /// Sets the app icon badge without clearing Notification Center when possible.
  ///
  /// On iOS 16+, `UNUserNotificationCenter.setBadgeCount` updates the badge only.
  /// Older `UIApplication.applicationIconBadgeNumber = 0` clears delivered
  /// notifications, which removed tray items when unread refreshed to 0.
  private func setApplicationBadgeCount(_ count: Int, result: @escaping FlutterResult) {
    if #available(iOS 16.0, *) {
      UNUserNotificationCenter.current().setBadgeCount(count) { _ in
        result(nil)
      }
      return
    }
    UIApplication.shared.applicationIconBadgeNumber = count
    result(nil)
  }
}
