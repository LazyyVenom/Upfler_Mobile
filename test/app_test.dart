import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/app/app.dart';
import 'package:upfler_mobile/app/splash_screen.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';

import 'support/fake_responder_adapter.dart';
import 'support/test_app.dart';

void main() {
  testWidgets('boots into the splash while the session restores', (
    tester,
  ) async {
    final overrides = await testOverrides(
      adapter: FakeResponderAdapter((options) => (200, <String, dynamic>{})),
      storage: InMemoryTokenStorage(),
    );
    await tester.pumpWidget(
      ProviderScope(overrides: overrides, child: const UpflerApp()),
    );
    expect(find.byType(SplashScreen), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(SplashScreen), findsNothing);
  });
}
