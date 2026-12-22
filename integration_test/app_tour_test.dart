import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/app/app.dart';
import 'package:upfler_mobile/app/bootstrap.dart';
import 'package:upfler_mobile/app/router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/features/habits/screens/habit_detail_screen.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_detail_header.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_item.dart';
import 'package:upfler_mobile/features/habits/data/habit_logs_repository.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_sheet.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/features/tasks/data/tasks_repository.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_item.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/features/timer/providers/focus_timer_provider.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';
import 'package:upfler_mobile/shared/widgets/ui_follow_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_theme_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_spinner.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';

const _username = String.fromEnvironment('TOUR_USER');
const _password = String.fromEnvironment('TOUR_PASSWORD');

void _requireCredentials() {
  if (_username.isEmpty || _password.isEmpty) {
    throw StateError(
      'The app tour needs an account. Pass '
      '--dart-define=TOUR_USER=<username> '
      '--dart-define=TOUR_PASSWORD=<password>.',
    );
  }
}

const _pages = [
  '/feed',
  '/today?tab=habits',
  '/today?tab=tasks',
  '/focus',
  '/you',
  '/feed/notifications',
  '/feed/saved',
  '/you?tab=progress',
  '/you?tab=learnings',
  '/you/settings',
  '/you/settings/pets',
  '/feed/users/$_username',
  '/feed/users/$_username/followers',
  '/feed/users/$_username/following',
];

Future<void> _settleRoute(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 100));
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

Future<void> _pumpUntilLoaded(WidgetTester tester) {
  return _pumpUntil(
    tester,
    () =>
        find.byType(CircularProgressIndicator).evaluate().isEmpty &&
        find.byType(UiSkeleton).evaluate().isEmpty &&
        find.byType(UiSpinner).evaluate().isEmpty &&
        _textContaining('Loading').evaluate().isEmpty,
    'loading indicators to clear',
  );
}

Future<void> _visit(WidgetTester tester, GoRouter router, String path) async {
  router.go(path);
  await _settleRoute(tester);
  await _pumpUntilLoaded(tester);
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await _pumpUntilFound(tester, finder);
  expect(finder, findsOneWidget, reason: 'tap target must be unambiguous');
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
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

Future<void> _cleanUp(
  ProviderContainer container, {
  String? taskTitle,
  String? postText,
  List<String> habitLogIds = const [],
}) async {
  final habitLogs = container.read(habitLogsRepositoryProvider);
  for (final logId in habitLogIds) {
    await habitLogs.remove(logId);
  }
  if (taskTitle != null) {
    final tasks = container.read(tasksRepositoryProvider);
    for (final task in (await tasks.fetchMine()).where(
      (task) => task.title == taskTitle,
    )) {
      await tasks.delete(task.id);
    }
  }
  if (postText != null) {
    final social = container.read(socialRepositoryProvider);
    final posts = await social.fetchUserPosts(_username);
    for (final post in posts.items.where(
      (post) => post.content.contains(postText),
    )) {
      await social.deletePost(post.id);
    }
  }
  await container.read(sessionProvider.notifier).logout();
}

void main() {
  _requireCredentials();
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('signs in and renders every screen against the live API', (
    tester,
  ) async {
    initTimeZones();
    final storage = SecureTokenStorage();
    await storage.clear();
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(overrides: appOverrides(prefs));
    addTearDown(container.dispose);

    String? createdTaskTitle;
    String? createdPostText;
    final createdHabitLogIds = <String>[];
    addTearDown(
      () => _cleanUp(
        container,
        taskTitle: createdTaskTitle,
        postText: createdPostText,
        habitLogIds: createdHabitLogIds,
      ),
    );

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const UpflerApp()),
    );
    final fields = find.byType(EditableText);
    await _pumpUntilFound(tester, fields);
    await binding.convertFlutterSurfaceToImage();
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    await binding.takeScreenshot('00_login');

    expect(fields, findsNWidgets(2));
    await tester.enterText(fields.at(0), _username);
    await tester.enterText(fields.at(1), _password);
    await _tap(tester, find.widgetWithText(UiButton, 'Log In'));
    await _pumpUntil(
      tester,
      () => container.read(sessionProvider).isSignedIn,
      'sign-in to complete',
    );

    expect(container.read(currentUsernameProvider), _username);

    container.read(themeControllerProvider.notifier).setMode(ThemeMode.dark);
    await tester.pump();
    expect(container.read(themeControllerProvider).mode, ThemeMode.dark);

    final router = container.read(routerProvider);
    final errors = <String>[];

    Future<void> shootPages(String prefix) async {
      for (final (index, path) in _pages.indexed) {
        await _visit(tester, router, path);
        final exception = tester.takeException();
        if (exception != null) {
          errors.add('$prefix$path: $exception');
        }
        expect(router.state.uri.toString(), path);
        final slug = path.replaceAll(RegExp('[/?=]'), '_');
        final name = '$prefix${(index + 1).toString().padLeft(2, '0')}_$slug';
        await binding.takeScreenshot(name);
      }
    }

    await shootPages('');

    await _visit(tester, router, '/you');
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
    for (var attempt = 0; attempt < 4; attempt++) {
      final before = container.read(themeControllerProvider).mode;
      if (before == ThemeMode.light) {
        break;
      }
      await _tap(tester, find.byType(UiThemeToggle));
      await _pumpUntil(
        tester,
        () => container.read(themeControllerProvider).mode != before,
        'theme mode to change from $before',
      );
    }
    expect(container.read(themeControllerProvider).mode, ThemeMode.light);

    await shootPages('light_');

    await _visit(tester, router, '/today?tab=habits');
    final habitItems = find.byType(HabitItem);
    await _pumpUntilFound(tester, habitItems);
    final firstHabit = tester.widget<HabitItem>(habitItems.first);
    final habitName = firstHabit.habit.name;
    final habitTemplateId = firstHabit.habit.templateId;
    final logDate = todayKey(container.read(profileTimeZoneProvider));
    Future<Set<String>> dayLogIds() async {
      final logs = await container
          .read(habitLogsRepositoryProvider)
          .fetch(
            templateId: habitTemplateId,
            fromDate: logDate,
            toDate: logDate,
          );
      return {for (final log in logs) log.id};
    }

    final logIdsBefore = await dayLogIds();
    await _tap(
      tester,
      find.descendant(
        of: habitItems.first,
        matching: find.widgetWithText(UiButton, 'Log'),
      ),
    );
    final submitLog = find.descendant(
      of: find.byType(HabitLogForm),
      matching: find.widgetWithText(UiButton, 'Log'),
    );
    await _pumpUntilFound(tester, submitLog);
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
    await _tap(tester, submitLog);
    await _pumpUntilGone(tester, submitLog);
    expect(submitLog, findsNothing);
    await binding.takeScreenshot('m02_habit_logged');
    createdHabitLogIds.addAll(
      (await dayLogIds()).where((id) => !logIdsBefore.contains(id)),
    );

    final taskTitle = 'Tour task ${DateTime.now().millisecondsSinceEpoch}';
    createdTaskTitle = taskTitle;
    await _visit(tester, router, '/today?tab=tasks');
    await _tap(tester, find.byKey(const Key('tab-create')));
    await _pumpUntilFound(tester, find.text('New task'));
    await _tap(tester, find.text('New task'));
    final taskInput = find.descendant(
      of: find.byType(TaskForm),
      matching: find.byType(EditableText),
    );
    await _pumpUntilFound(tester, taskInput);
    await tester.enterText(taskInput.first, taskTitle);
    await tester.pump();
    await _tap(tester, find.widgetWithText(UiButton, 'Add'));
    await _pumpUntilFound(tester, find.text(taskTitle));
    await binding.takeScreenshot('m03_task_created');
    await _tap(
      tester,
      find.descendant(
        of: find.widgetWithText(TaskItem, taskTitle),
        matching: find.byType(UiCheckbox),
      ),
    );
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

    await _visit(tester, router, '/focus');
    final startControl = find.widgetWithText(UiButton, 'Start');
    final pauseControl = find.widgetWithText(UiButton, 'Pause');
    final resumeControl = find.widgetWithText(UiButton, 'Resume');
    await _pumpUntilFound(tester, startControl);
    final idleTimer = container.read(focusTimerProvider);
    expect(
      idleTimer.isRunning,
      isFalse,
      reason: 'focus timer must start idle; prefs are in-memory per run',
    );
    expect(idleTimer.sessionStartedAt, isNull);
    await _tap(tester, startControl);
    await _pumpUntil(
      tester,
      () => container.read(focusTimerProvider).isRunning,
      'focus timer to start',
    );
    await _pumpUntilFound(tester, pauseControl);
    await binding.takeScreenshot('m05_focus_started');
    await _tap(tester, pauseControl);
    await _pumpUntil(
      tester,
      () => !container.read(focusTimerProvider).isRunning,
      'focus timer to pause',
    );
    await _pumpUntilFound(tester, resumeControl);
    await binding.takeScreenshot('m06_focus_stopped');
    await _tap(tester, resumeControl);
    await _pumpUntil(
      tester,
      () => container.read(focusTimerProvider).isRunning,
      'focus timer to resume',
    );
    await _pumpUntilFound(tester, pauseControl);
    await _tap(tester, pauseControl);
    await _pumpUntilFound(tester, resumeControl);

    final postText = 'Tour post ${DateTime.now().millisecondsSinceEpoch}';
    createdPostText = postText;
    await _visit(tester, router, '/feed');
    await _tap(tester, find.byKey(const Key('tab-create')));
    await _pumpUntilFound(tester, find.text('New post'));
    await _tap(tester, find.text('New post'));
    await _pumpUntilFound(tester, find.widgetWithText(UiButton, 'Post'));
    final postInput = find
        .descendant(
          of: find.byType(CreatePostForm),
          matching: find.byType(EditableText),
        )
        .last;
    await tester.enterText(postInput, postText);
    await tester.pump();
    await binding.takeScreenshot('m07_post_composer');
    await _tap(tester, find.widgetWithText(UiButton, 'Post'));
    await _pumpUntilGone(tester, find.widgetWithText(UiButton, 'Post'));

    await _visit(tester, router, '/feed/users/$_username');
    await _pumpUntilFound(tester, _textContaining(postText));
    await binding.takeScreenshot('m08_post_created');

    await _visit(tester, router, '/feed');
    final homeFeedPost = find.descendant(
      of: find.byType(FeedPostCard),
      matching: _textContaining(postText),
    );
    final homeScrollable = find.descendant(
      of: find.byType(CustomScrollView),
      matching: find.byType(Scrollable),
    );
    for (var i = 0; i < 80 && homeFeedPost.evaluate().isEmpty; i++) {
      await tester.drag(homeScrollable.first, const Offset(0, -300));
      await tester.pump(const Duration(milliseconds: 200));
    }
    await tester.ensureVisible(homeFeedPost.first);
    await tester.pump();
    expect(homeFeedPost, findsAtLeastNWidgets(1));
    await binding.takeScreenshot('m08b_home_feed_post');

    await _visit(tester, router, '/feed/users/$_username');
    final postId = find
        .byType(FeedPostCard)
        .evaluate()
        .map((element) => element.widget as FeedPostCard)
        .firstWhere(
          (card) => card.post.content.contains(postText),
          orElse: () => fail(
            'No FeedPostCard on /feed/users/$_username shows "$postText"',
          ),
        )
        .post
        .id;
    await _visit(tester, router, '/p/$postId');
    expect(router.state.uri.path, '/feed/posts/$postId');
    expect(
      find.descendant(
        of: find.byType(FeedPostCard),
        matching: _textContaining(postText),
      ),
      findsAtLeastNWidgets(1),
    );
    await binding.takeScreenshot('d02_post_detail');

    await _visit(tester, router, '/feed');
    await _pumpUntil(
      tester,
      () => container.read(suggestedPeopleProvider).value != null,
      'suggested people',
    );
    final people = container.read(suggestedPeopleProvider).requireValue;
    if (people.users.isEmpty) {
      fail('No suggested people on /feed to follow');
    }
    final shown = people.users.take(3);
    final target = shown.firstWhere(
      (user) => !people.isFollowing(user.username),
      orElse: () => shown.first,
    );
    final startedFollowing = people.isFollowing(target.username);
    final targetRow = find.byKey(ValueKey(target.username));
    final feedScrollable = find.descendant(
      of: find.byType(CustomScrollView),
      matching: find.byType(Scrollable),
    );
    for (var i = 0; i < 20 && targetRow.evaluate().isEmpty; i++) {
      await tester.drag(feedScrollable.first, const Offset(0, -300));
      await tester.pump(const Duration(milliseconds: 200));
    }
    await tester.ensureVisible(targetRow.first);
    await tester.pump();
    final followButton = find.descendant(
      of: targetRow,
      matching: find.byType(UiFollowButton),
    );
    Future<void> toggleTo(String label, String shot) async {
      await _tap(tester, followButton);
      await _pumpUntilFound(
        tester,
        find.descendant(of: targetRow, matching: find.text(label)),
      );
      await binding.takeScreenshot(shot);
    }

    if (startedFollowing) {
      await toggleTo('Follow', 'm10_unfollowed');
      await toggleTo('Following', 'm09_followed');
    } else {
      await toggleTo('Following', 'm09_followed');
      await toggleTo('Follow', 'm10_unfollowed');
    }

    await _visit(tester, router, '/you');
    await _tap(tester, find.byKey(const ValueKey('avatar-edit-badge')));
    await _pumpUntilFound(tester, find.text('Avatar'));
    await _settleRoute(tester);
    await _pumpUntilLoaded(tester);
    await binding.takeScreenshot('m11_avatar_studio');
    await _tap(tester, find.bySemanticsLabel('Close'));
    await _pumpUntilGone(tester, find.text('Avatar'));

    await _visit(tester, router, '/today?tab=habits');
    final habitNameInList = find.descendant(
      of: find.byType(HabitItem),
      matching: find.text(habitName),
    );
    await _tap(tester, habitNameInList);
    await _pumpUntilFound(tester, find.byType(HabitDetailScreen));
    await _pumpUntilLoaded(tester);
    expect(router.state.uri.path, startsWith('/today/habits/'));
    expect(
      find.descendant(
        of: find.byType(HabitDetailHeader),
        matching: find.text(habitName),
      ),
      findsOneWidget,
    );
    await binding.takeScreenshot('d01_habit_detail');

    expect(errors, isEmpty);
    expect(find.text('Page Not Found'), findsNothing);
  });
}
