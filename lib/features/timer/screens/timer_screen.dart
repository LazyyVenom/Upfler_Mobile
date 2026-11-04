import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_notice_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/timer/widgets/detected_habits_widget.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_history_widget.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_settings_sheet.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_stage.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_stats_widget.dart';
import 'package:upfler_mobile/features/timer/widgets/stopwatch_stage.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class TimerScreen extends ConsumerStatefulWidget {
  const TimerScreen({super.key});

  @override
  ConsumerState<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends ConsumerState<TimerScreen> {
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

  Future<void> _loadAll() {
    final sessions = ref.read(focusSessionsProvider.notifier);
    return Future.wait<void>([
      sessions.fetchSettings(),
      sessions.fetchSessions(),
      sessions.fetchStats(),
    ]);
  }

  Future<void> _refresh() {
    ref.invalidate(focusHabitsProvider);
    final sessions = ref.read(focusSessionsProvider.notifier);
    return Future.wait<void>([sessions.fetchSessions(), sessions.fetchStats()]);
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    ref.listen(focusNoticesProvider, (previous, next) {
      if (next.isEmpty) {
        return;
      }
      final toast = UiToast.of(context);
      for (final notice in next) {
        final icon = notice.icon;
        toast.push(
          text: notice.text,
          icon: icon == null ? null : FaIcon(icon, size: UiIconSize.sm),
        );
      }
      ref.read(focusNoticesProvider.notifier).consume();
    });
    ref.listen(profileTimeZoneProvider, (previous, next) {
      ref.read(focusSessionsProvider.notifier).fetchStats();
    });

    final stats = ref.watch(focusSessionsProvider.select((s) => s.stats));
    final timeZone = ref.watch(profileTimeZoneProvider);
    final today = todayKey(timeZone);
    final sessionsToday =
        stats?.byDay.where((day) => day.date == today).firstOrNull?.sessions ??
        0;

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: _refresh,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(
              UiSpace.s4,
              UiSpace.s4,
              UiSpace.s4,
              UiSpace.s8,
            ),
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: ui.border)),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: UiSpace.s2),
                  child: Row(
                    children: [
                      Expanded(
                        child: UiTabs(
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
                          onChanged: (index) => setState(() => _tab = index),
                        ),
                      ),
                      const SizedBox(width: UiSpace.s3),
                      Flexible(
                        child: UiText(
                          sessionsToday > 0
                              ? '$sessionsToday ${sessionsToday == 1 ? 'Session' : 'Sessions'} Today'
                              : 'Focus & Flow',
                          size: UiTextSize.xs,
                          weight: UiWeight.medium,
                          color: ui.textMuted,
                          align: TextAlign.end,
                        ),
                      ),
                      if (_tab == 0) ...[
                        const SizedBox(width: UiSpace.s2),
                        UiButton(
                          iconOnly: true,
                          variant: UiButtonVariant.ghost,
                          size: UiButtonSize.sm,
                          semanticLabel: 'Timer settings',
                          leftIcon: FaIcon(
                            FontAwesomeIcons.gear,
                            size: UiIconSize.md,
                            color: ui.textMuted,
                          ),
                          onPressed: () => showFocusSettingsSheet(context),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: UiSpace.s4),
              if (_tab == 0) const FocusStage() else const StopwatchStage(),
              const SizedBox(height: UiSpace.s6),
              const FocusStatsWidget(),
              const SizedBox(height: UiSpace.s4),
              const FocusHistoryWidget(),
              const SizedBox(height: UiSpace.s4),
              const DetectedHabitsWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
