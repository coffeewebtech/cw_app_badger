import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:cw_app_badger/cw_app_badger.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('isAppBadgeSupported returns a bool', (WidgetTester tester) async {
    final bool supported = await CwAppBadger.isAppBadgeSupported();
    expect(supported, isA<bool>());
  });
}
