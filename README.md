# cw_app_badger

App launcher badge plugin for **iOS** and **Android**, with **Swift Package Manager**
support.

Maintained fork based on the discontinued
[`flutter_app_badger`](https://github.com/g123k/flutter_app_badger) (Apache-2.0).
Includes CoffeeWeb’s iOS 16+ badge fix so clearing the badge does not wipe
Notification Center.

## Usage

```dart
import 'package:cw_app_badger/cw_app_badger.dart';

await CwAppBadger.updateBadgeCount(5);
await CwAppBadger.updateBadgeCount(0); // clear without wiping notifications (iOS 16+)
await CwAppBadger.removeBadge();
final supported = await CwAppBadger.isAppBadgeSupported();
```

## Platforms

| Platform | Notes |
|----------|--------|
| iOS 15+  | SPM + CocoaPods; uses `UNUserNotificationCenter.setBadgeCount` on iOS 16+ |
| Android  | ShortcutBadger |

## Migration from `flutter_app_badger`

```diff
- import 'package:flutter_app_badger/flutter_app_badger.dart';
+ import 'package:cw_app_badger/cw_app_badger.dart';

- FlutterAppBadger.updateBadgeCount(n);
+ CwAppBadger.updateBadgeCount(n);
```

## License

Apache-2.0. Includes original copyright from `flutter_app_badger` where applicable.
