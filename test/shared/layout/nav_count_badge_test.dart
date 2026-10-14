import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/layout/nav_count_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';

import '../widgets/widget_test_host.dart';

void main() {
  testWidgets('shows the count and caps it at 99+', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(const NavCountBadge(count: 7)),
    );
    expect(find.text('7'), findsOneWidget);
    expect(tester.getSize(find.byType(UiBadge)).height, 20);

    await tester.pumpWidget(
      themedWidgetTestHost(const NavCountBadge(count: 120)),
    );
    expect(find.text('99+'), findsOneWidget);
  });
}
