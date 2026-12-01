import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cw_app_badger/cw_app_badger.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('com.coffeeweb/cw_app_badger');
  final log = <MethodCall>[];

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          log.add(methodCall);
          if (methodCall.method == 'isAppBadgeSupported') {
            return true;
          }
          return null;
        });
  });

  tearDown(() {
    log.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('updateBadgeCount invokes channel', () async {
    await CwAppBadger.updateBadgeCount(3);
    expect(log.single.method, 'updateBadgeCount');
    expect(log.single.arguments, {'count': 3});
  });

  test('removeBadge invokes channel', () async {
    await CwAppBadger.removeBadge();
    expect(log.single.method, 'removeBadge');
  });

  test('isAppBadgeSupported returns bool', () async {
    expect(await CwAppBadger.isAppBadgeSupported(), isTrue);
  });
}
