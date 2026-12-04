import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/app/error_widget.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

class _Flaky extends StatelessWidget {
  const _Flaky({required this.fail});

  final ValueNotifier<bool> fail;

  @override
  Widget build(BuildContext context) {
    if (fail.value) throw StateError('render exploded');
    return const Text('all good');
  }
}

void main() {
  testWidgets('debug builds keep the default error widget', (tester) async {
    final original = ErrorWidget.builder;
    installFailureErrorWidget(release: false);
    expect(ErrorWidget.builder, same(original));
    ErrorWidget.builder = original;
  });

  testWidgets('release builds show the sleepy dragon and can try again', (
    tester,
  ) async {
    final original = ErrorWidget.builder;
    installFailureErrorWidget(release: true);
    final fail = ValueNotifier(true);
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(UiColors.light(), Brightness.light),
        home: Scaffold(body: _Flaky(fail: fail)),
      ),
    );
    expect(tester.takeException(), isStateError);

    expect(find.byKey(const ValueKey('failure-view-broken')), findsOneWidget);
    expect(find.text("Something broke. We've been notified."), findsOneWidget);
    expect(find.byType(UiFailurePet), findsOneWidget);

    fail.value = false;
    await tester.tap(find.text('Try again'));
    await tester.pump();

    expect(find.text('all good'), findsOneWidget);
    expect(find.byType(UiBuildFailure), findsNothing);
    ErrorWidget.builder = original;
  });

  testWidgets('a cramped failure uses the inline layout', (tester) async {
    final original = ErrorWidget.builder;
    installFailureErrorWidget(release: true);
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(UiColors.light(), Brightness.light),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              height: 260,
              child: _Flaky(fail: ValueNotifier(true)),
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isStateError);
    expect(find.byKey(const ValueKey('failure-inline-broken')), findsOneWidget);
    ErrorWidget.builder = original;
  });

  testWidgets('works without an app theme above it', (tester) async {
    await tester.pumpWidget(
      buildFailureErrorWidget(
        FlutterErrorDetails(exception: StateError('no theme')),
      ),
    );
    expect(find.text("Something broke. We've been notified."), findsOneWidget);
  });
}
