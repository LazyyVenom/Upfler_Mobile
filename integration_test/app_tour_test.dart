import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/app/app.dart';
import 'package:upfler_mobile/app/bootstrap.dart';
import 'package:upfler_mobile/app/router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_profile_picker.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_item.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_sheet.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_quick_add.dart';
import 'package:upfler_mobile/features/timer/providers/focus_timer_provider.dart';
import 'package:upfler_mobile/features/timer/widgets/timer_pill_button.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_follow_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_theme_toggle.dart';

const _username = String.fromEnvironment('TOUR_USER', defaultValue: 'demo');
const _password = String.fromEnvironment(
  'TOUR_PASSWORD',
  defaultValue: 'demo12345',
);

const _pages = [
  '/home',
  '/habits',
  '/tasks',
  '/timer',
  '/you',
  '/notifications',
  '/saved',
  '/progress',
  '/learnings',
  '/pets',
  '/treasures',
  '/u/$_username',
  '/u/$_username/followers',
  '/u/$_username/following',
];

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> _pumpUntil(
  WidgetTester tester,
  bool Function() done,
  String what,
) async {
  final deadline = DateTime.now().add(const Duration(seconds: 20));
  while (!done()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('Timed out waiting for $what');
    }
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pump();
}

Future<void> _pumpUntilFound(WidgetTester tester, Finder finder) {
  return _pumpUntil(
    tester,
    () => finder.evaluate().isNotEmpty,
    'finder $finder',
  );
}

Future<void> _pumpUntilGone(WidgetTester tester, Finder finder) {
  return _pumpUntil(
    tester,
    () => finder.evaluate().isEmpty,
    'finder $finder to disappear',
  );
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await _pumpUntilFound(tester, finder);
  await tester.ensureVisible(finder.first);
  await tester.pump();
  await tester.tap(finder.first);
  await tester.pump();
}

Finder _textContaining(String fragment) {
  return find.byWidgetPredicate((widget) {
    if (widget is Text) {
      return (widget.data ?? widget.textSpan?.toPlainText() ?? '').contains(
        fragment,
      );
    }
    if (widget is RichText) {
      return widget.text.toPlainText().contains(fragment);
    }
    return false;
  });
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('signs in and renders every screen against the live API', (
    tester,
  ) async {
    initTimeZones();
    const storage = SecureTokenStorage();
    await storage.clear();
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(overrides: appOverrides(prefs));
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const UpflerApp()),
    );
    await _settle(tester);
    await binding.convertFlutterSurfaceToImage();
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    await binding.takeScreenshot('00_login');

    final fields = find.byType(EditableText);
    expect(fields, findsNWidgets(2));
    await tester.enterText(fields.at(0), _username);
    await tester.enterText(fields.at(1), _password);
    await tester.tap(find.text('Log In').last);
    await _settle(tester);

    expect(container.read(sessionProvider).isSignedIn, isTrue);
    expect(container.read(currentUsernameProvider), _username);

    final router = container.read(routerProvider);
    final errors = <String>[];

    Future<void> shootPages(String prefix) async {
      for (final (index, path) in _pages.indexed) {
        router.go(path);
        await _settle(tester);
        final exception = tester.takeException();
        if (exception != null) {
          errors.add('$prefix$path: $exception');
        }
        expect(router.routerDelegate.currentConfiguration.uri.path, path);
        final name =
            '$prefix${(index + 1).toString().padLeft(2, '0')}_${path.replaceAll('/', '_')}';
        await binding.takeScreenshot(name);
      }
    }

    await shootPages('');

    router.go('/you');
    await _settle(tester);
    await tester.scrollUntilVisible(
      find.byType(UiThemeToggle),
      300,
      scrollable: find
          .descendant(
            of: find.byType(RefreshIndicator),
            matching: find.byType(Scrollable),
          )
          .first,
      maxScrolls: 60,
    );
    await _settle(tester);
    for (var attempt = 0; attempt < 4; attempt++) {
      if (container.read(themeControllerProvider).mode == ThemeMode.light) {
        break;
      }
      await tester.tap(find.byType(UiThemeToggle));
      await _settle(tester);
    }
    expect(container.read(themeControllerProvider).mode, ThemeMode.light);
    await _settle(tester);

    await shootPages('light_');

    router.go('/habits');
    await _settle(tester);
    final firstHabit = tester.widget<HabitItem>(find.byType(HabitItem).first);
    final habitName = firstHabit.habit.name;
    await _tap(tester, find.widgetWithText(UiButton, 'Log'));
    await _pumpUntilFound(tester, find.text('Submit Progress'));
    await tester.enterText(
      find
          .descendant(
            of: find.byType(HabitLogForm),
            matching: find.byType(EditableText),
          )
          .first,
      '1',
    );
    await tester.pump();
    await binding.takeScreenshot('m01_habit_log_sheet');
    await _tap(tester, find.widgetWithText(UiButton, 'Submit Progress'));
    await _pumpUntilGone(tester, find.text('Submit Progress'));
    expect(find.text('Submit Progress'), findsNothing);
    await binding.takeScreenshot('m02_habit_logged');

    final taskTitle = 'Tour task ${DateTime.now().millisecondsSinceEpoch}';
    router.go('/tasks');
    await _settle(tester);
    final taskInput = find.descendant(
      of: find.byType(TaskQuickAdd),
      matching: find.byType(EditableText),
    );
    await _pumpUntilFound(tester, taskInput);
    await tester.enterText(taskInput, taskTitle);
    await tester.pump();
    await _tap(tester, find.widgetWithText(UiButton, 'Add'));
    await _pumpUntilFound(tester, find.text(taskTitle));
    await binding.takeScreenshot('m03_task_created');
    await _tap(tester, find.text(taskTitle));
    await _pumpUntil(tester, () {
      final texts = find
          .byType(Text)
          .evaluate()
          .map((element) => element.widget as Text)
          .where((text) => text.data == taskTitle);
      return texts.any(
        (text) => text.style?.decoration == TextDecoration.lineThrough,
      );
    }, 'task "$taskTitle" to be struck through');
    await binding.takeScreenshot('m04_task_completed');

    router.go('/timer');
    await _settle(tester);
    if (container.read(focusTimerProvider).isRunning) {
      await _tap(tester, find.widgetWithText(TimerPillButton, 'Pause'));
      await _pumpUntil(
        tester,
        () => !container.read(focusTimerProvider).isRunning,
        'focus timer to pause',
      );
    }
    await _tap(
      tester,
      find.widgetWithText(TimerPillButton, 'Start').evaluate().isNotEmpty
          ? find.widgetWithText(TimerPillButton, 'Start')
          : find.widgetWithText(TimerPillButton, 'Resume'),
    );
    await _pumpUntil(
      tester,
      () => container.read(focusTimerProvider).isRunning,
      'focus timer to start',
    );
    await _pumpUntilFound(
      tester,
      find.widgetWithText(TimerPillButton, 'Pause'),
    );
    await binding.takeScreenshot('m05_focus_started');
    await _tap(tester, find.widgetWithText(TimerPillButton, 'Pause'));
    await _pumpUntil(
      tester,
      () => !container.read(focusTimerProvider).isRunning,
      'focus timer to stop',
    );
    await _pumpUntil(
      tester,
      () =>
          find
              .widgetWithText(TimerPillButton, 'Resume')
              .evaluate()
              .isNotEmpty ||
          find.widgetWithText(TimerPillButton, 'Start').evaluate().isNotEmpty,
      'focus timer resume or start control',
    );
    await binding.takeScreenshot('m06_focus_stopped');

    final postText = 'Tour post ${DateTime.now().millisecondsSinceEpoch}';
    router.go('/home');
    await _settle(tester);
    await _tap(
      tester,
      find.text('Share your progress, learnings, or milestone...'),
    );
    await _pumpUntilFound(
      tester,
      find.widgetWithText(UiButton, 'Publish Post'),
    );
    final postInput = find
        .descendant(
          of: find.byType(CreatePostForm),
          matching: find.byType(EditableText),
        )
        .last;
    await tester.enterText(postInput, postText);
    await tester.pump();
    await binding.takeScreenshot('m07_post_composer');
    await _tap(tester, find.widgetWithText(UiButton, 'Publish Post'));
    await _pumpUntilGone(tester, find.widgetWithText(UiButton, 'Publish Post'));
    router.go('/u/$_username');
    await _settle(tester);
    await _pumpUntilFound(tester, _textContaining(postText));
    await binding.takeScreenshot('m08_post_created');

    final postId = find
        .byType(FeedPostCard)
        .evaluate()
        .map((element) => element.widget as FeedPostCard)
        .firstWhere((card) => card.post.content.contains(postText))
        .post
        .id;
    router.go('/p/$postId');
    await _settle(tester);
    expect(router.routerDelegate.currentConfiguration.uri.path, '/p/$postId');
    expect(_textContaining(postText), findsWidgets);
    await binding.takeScreenshot('d02_post_detail');

    router.go('/home');
    await _settle(tester);
    await _pumpUntil(
      tester,
      () => container.read(suggestedPeopleProvider).value != null,
      'suggested people',
    );
    final people = container.read(suggestedPeopleProvider).requireValue;
    final target = people.users.firstWhere(
      (user) => !people.isFollowing(user.username),
      orElse: () => people.users.first,
    );
    final row = find
        .descendant(
          of: find.byKey(ValueKey(target.username)).first,
          matching: find.byType(UiFollowButton),
        )
        .first;
    await _tap(tester, row);
    await _pumpUntilFound(
      tester,
      find.descendant(
        of: find.byKey(ValueKey(target.username)).first,
        matching: find.text('Following'),
      ),
    );
    await binding.takeScreenshot('m09_followed');
    await _tap(tester, row);
    await _pumpUntilFound(
      tester,
      find.descendant(
        of: find.byKey(ValueKey(target.username)).first,
        matching: find.text('Follow'),
      ),
    );
    await binding.takeScreenshot('m10_unfollowed');

    router.go('/you');
    await _settle(tester);
    await _tap(
      tester,
      find.descendant(
        of: find.byType(AvatarProfilePicker),
        matching: find.byType(UiPressable),
      ),
    );
    await _pumpUntilFound(tester, find.text('Save Avatar'));
    await binding.takeScreenshot('m11_avatar_studio');

    router.go('/habits');
    await _settle(tester);
    router.go('/h/${firstHabit.habit.templateId}');
    await _settle(tester);
    expect(
      router.routerDelegate.currentConfiguration.uri.path,
      startsWith('/h/'),
    );
    await _settle(tester);
    expect(find.text(habitName), findsWidgets);
    await binding.takeScreenshot('d01_habit_detail');

    expect(errors, isEmpty);
    expect(find.text('Page Not Found'), findsNothing);
  });
}
