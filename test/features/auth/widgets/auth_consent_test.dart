import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/auth/screens/login_screen.dart';
import 'package:upfler_mobile/features/auth/widgets/auth_consent.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/utils/external_links.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';
import '../auth_fonts.dart';

const _consent =
    'By continuing, you agree to our Terms of Use and Privacy Policy '
    'and confirm you are 13 or older.';

Future<List<Uri>> _pump(
  WidgetTester tester, {
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  final opened = <Uri>[];
  final overrides = await testOverrides(
    adapter: FakeResponderAdapter((_) => (200, <String, dynamic>{})),
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        linkOpenerProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
      ],
      child: MaterialApp(
        theme: themeFor(brightness, AccentId.indigo),
        home: const UiToastHost(child: LoginScreen()),
      ),
    ),
  );
  return opened;
}

String _plainText(WidgetTester tester, Finder consent) {
  final rich = tester.widget<RichText>(
    find.descendant(of: consent, matching: find.byType(RichText)).first,
  );
  final buffer = StringBuffer();
  rich.text.visitChildren((span) {
    if (span is TextSpan && span.text != null) {
      buffer.write(span.text);
    } else if (span is WidgetSpan) {
      final label = find.descendant(
        of: find.byWidget(span.child),
        matching: find.byType(Text),
      );
      buffer.write(tester.widget<Text>(label).data);
    }
    return true;
  });
  return buffer.toString();
}

void main() {
  useAuthFonts();

  testWidgets('renders the consent line with accessible links', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester);

    final consent = find.byType(AuthConsent);
    expect(consent, findsOneWidget);
    expect(_plainText(tester, consent), _consent);
    for (final label in ['Terms of Use', 'Privacy Policy']) {
      expect(
        tester.getSemantics(find.bySemanticsLabel(label)),
        matchesSemantics(label: label, isLink: true, hasTapAction: true),
      );
      expect(
        tester.getSize(find.bySemanticsLabel(label)).height,
        greaterThanOrEqualTo(20),
      );
    }
    semantics.dispose();
  });

  testWidgets('tapping the links opens the terms and privacy pages', (
    tester,
  ) async {
    final opened = await _pump(tester, brightness: Brightness.dark);

    await tester.tap(find.text('Terms of Use'));
    await tester.tap(find.text('Privacy Policy'));
    await tester.pump();

    expect(opened, [
      Uri.parse('https://upfler.com/terms'),
      Uri.parse('https://upfler.com/privacy'),
    ]);
  });

  testWidgets('the password sheet shows the consent line under sign in', (
    tester,
  ) async {
    final opened = await _pump(tester);

    await tester.tap(find.text('Sign in with password'));
    await tester.pumpAndSettle();

    expect(find.byType(AuthConsent), findsNWidgets(2));
    final sheetConsent = find.byType(AuthConsent).last;
    expect(
      tester.getTopLeft(sheetConsent).dy,
      greaterThan(tester.getBottomLeft(find.text('Sign in')).dy),
    );
    await tester.tap(
      find.descendant(of: sheetConsent, matching: find.text('Terms of Use')),
    );
    await tester.pump();

    expect(opened, [Uri.parse('https://upfler.com/terms')]);
  });
}
