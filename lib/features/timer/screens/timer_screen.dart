import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_notice_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_history_widget.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_settings_sheet.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_stage.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_stats_widget.dart';
import 'package:upfler_mobile/features/timer/widgets/stopwatch_stage.dart';
import 'package:upfler_mobile/shared/utils/reward_toasts.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

class TimerScreen extends ConsumerStatefulWidget {
  const TimerScreen({super.key});

  @override
  ConsumerState<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends ConsumerState<TimerScreen> {
  final _stageKey = GlobalKey();
  final _drag = ValueNotifier<double>(0);
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _loadAll();
      }
    });
  }

  @override
  void dispose() {
    _drag.dispose();
    super.dispose();
  }

  Future<void> _loadAll() {
    final sessions = ref.read(focusSessionsProvider.notifier);
    final pets = ref.read(petsProvider);
    return Future.wait<void>([
      sessions.fetchSettings(),
      sessions.fetchSessions(),
      sessions.fetchStats(),
      if (pets.pets.isEmpty && !pets.loading)
        ref.read(petsProvider.notifier).fetchPets(),
    ]);
  }

  Future<void> _refresh() {
    final sessions = ref.read(focusSessionsProvider.notifier);
    return Future.wait<void>([
      ref.read(myHabitsProvider.notifier).refresh(),
      sessions.fetchSessions(),
      sessions.fetchStats(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(focusNoticesProvider, (previous, next) {
      if (next.isEmpty) {
        return;
      }
      for (final notice in next) {
        final rewards = notice.rewards;
        if (rewards != null) {
          announceRewards(_stageKey.currentContext ?? context, rewards);
          continue;
        }
        final icon = notice.icon;
        UiToast.of(context).push(
          text: notice.text,
          tone: UiToastTone.error,
          icon: icon == null ? null : FaIcon(icon, size: UiIconSize.sm),
        );
      }
      ref.read(focusNoticesProvider.notifier).consume();
    });
    ref.listen(profileTimeZoneProvider, (previous, next) {
      ref.read(focusSessionsProvider.notifier).fetchStats();
    });

    return UiPage(
      onRefresh: _refresh,
      body: UiSwipeTabs(
        index: _tab,
        count: 2,
        drag: _drag,
        onChanged: (index) => setState(() => _tab = index),
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.only(bottom: UiSpace.s10),
          children: [
            UiAppBar(
              title: 'Focus',
              large: true,
              actions: [
                if (_tab == 0)
                  UiIconAction(
                    icon: FontAwesomeIcons.gear,
                    semanticLabel: 'Timer settings',
                    onTap: () => showFocusSettingsSheet(context),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  UiTabs(
                    tabs: const [
                      UiTab(
                        label: 'Timer',
                        icon: FaIcon(
                          FontAwesomeIcons.clock,
                          size: UiIconSize.sm,
                        ),
                      ),
                      UiTab(
                        label: 'Stopwatch',
                        icon: FaIcon(
                          FontAwesomeIcons.stopwatch,
                          size: UiIconSize.sm,
                        ),
                      ),
                    ],
                    selectedIndex: _tab,
                    drag: _drag,
                    onChanged: (index) => setState(() => _tab = index),
                  ),
                  const SizedBox(height: UiSpace.s4),
                  UiSwipeSlide(
                    child: KeyedSubtree(
                      key: _stageKey,
                      child: _tab == 0
                          ? const FocusStage()
                          : const StopwatchStage(),
                    ),
                  ),
                  const SizedBox(height: UiSpace.s4),
                  const FocusStatsWidget(),
                  const SizedBox(height: UiSpace.s4),
                  const FocusHistoryWidget(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
