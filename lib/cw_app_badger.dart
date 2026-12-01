import 'package:flutter/services.dart';

/// Updates the app launcher badge count on iOS and Android.
///
/// Maintained fork of the discontinued `flutter_app_badger` plugin with
/// Swift Package Manager support and iOS 16+ badge APIs that do not clear
/// Notification Center when setting the badge to zero.
class CwAppBadger {
  static const MethodChannel _channel = MethodChannel(
    'com.coffeeweb/cw_app_badger',
  );

  /// Sets the launcher badge to [count].
  static Future<void> updateBadgeCount(int count) {
    return _channel.invokeMethod('updateBadgeCount', <String, dynamic>{
      'count': count,
    });
  }

  /// Clears the launcher badge (equivalent to [updateBadgeCount] with `0`).
  static Future<void> removeBadge() {
    return _channel.invokeMethod('removeBadge');
  }

  /// Returns whether badge updates are supported on this device.
  static Future<bool> isAppBadgeSupported() async {
    final bool? supported = await _channel.invokeMethod('isAppBadgeSupported');
    return supported ?? false;
  }
}
