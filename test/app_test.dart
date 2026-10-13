import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/app/app.dart';

void main() {
  testWidgets('app shows Upfler', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: UpflerApp()));

    expect(find.text('Upfler'), findsOneWidget);
  });
}
