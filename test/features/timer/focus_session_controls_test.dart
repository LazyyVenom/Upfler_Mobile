import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_session_controls.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

Future<void> _pump(
  WidgetTester tester, {
  required bool isRunning,
  FocusEndAction? end,
  VoidCallback? onStart,
  VoidCallback? onPause,
}) {
  return tester.pumpWidget(
    MaterialApp(
      theme: themeFor(Brightness.light, AccentId.indigo),
      home: Material(
        child: Center(
          child: FocusSessionControls(
            isRunning: isRunning,
            startLabel: 'Resume',
            onStart: onStart ?? () {},
            onPause: onPause ?? () {},
            end: end,
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('End is hidden while running and shown when paused', (
    tester,
  ) async {
    final end = FocusEndAction(
      prompt: 'Save 1m as a partial session?',
      onConfirm: () {},
    );
    await _pump(tester, isRunning: true, end: end);
    expect(find.text('Pause'), findsOneWidget);
    expect(find.text('End'), findsNothing);

    await _pump(tester, isRunning: false, end: end);
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('End'), findsOneWidget);
  });

  testWidgets('no End without an end action', (tester) async {
    await _pump(tester, isRunning: false);
    expect(find.text('End'), findsNothing);
  });

  testWidgets('the inline confirm shows the prompt and can be cancelled', (
    tester,
  ) async {
    var confirmed = 0;
    await _pump(
      tester,
      isRunning: false,
      end: FocusEndAction(
        prompt: 'Save 2m 5s as a partial session?',
        onConfirm: () => confirmed++,
      ),
    );

    await tester.tap(find.text('End'));
    await tester.pump();
    expect(find.text('Save 2m 5s as a partial session?'), findsOneWidget);
    expect(find.text('Resume'), findsNothing);
    expect(find.text('End session'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pump();
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('End'), findsOneWidget);
    expect(confirmed, 0);
  });

  testWidgets('End session confirms once and closes the prompt', (
    tester,
  ) async {
    var confirmed = 0;
    await _pump(
      tester,
      isRunning: false,
      end: FocusEndAction(
        prompt: 'End without saving?',
        onConfirm: () => confirmed++,
      ),
    );

    await tester.tap(find.text('End'));
    await tester.pump();
    await tester.tap(find.text('End session'));
    await tester.pump();

    expect(confirmed, 1);
    expect(find.text('End without saving?'), findsNothing);
    expect(find.text('Resume'), findsOneWidget);
  });

  testWidgets('the confirm closes when the session resumes elsewhere', (
    tester,
  ) async {
    final end = FocusEndAction(prompt: 'End without saving?', onConfirm: () {});
    await _pump(tester, isRunning: false, end: end);
    await tester.tap(find.text('End'));
    await tester.pump();
    expect(find.text('End without saving?'), findsOneWidget);

    await _pump(tester, isRunning: true, end: end);
    expect(find.text('End without saving?'), findsNothing);
    expect(find.text('Pause'), findsOneWidget);
  });

  testWidgets('the primary control starts and pauses', (tester) async {
    var starts = 0;
    var pauses = 0;
    await _pump(
      tester,
      isRunning: false,
      onStart: () => starts++,
      onPause: () => pauses++,
    );
    await tester.tap(find.text('Resume'));
    await _pump(
      tester,
      isRunning: true,
      onStart: () => starts++,
      onPause: () => pauses++,
    );
    await tester.tap(find.text('Pause'));
    expect(starts, 1);
    expect(pauses, 1);
  });
}
