import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_clock_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/timer/utils/focus_clock.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/relative_time.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

enum _HistoryFilter { all, timer, stopwatch }

class FocusHistoryWidget extends ConsumerStatefulWidget {
  const FocusHistoryWidget({super.key});

  @override
  ConsumerState<FocusHistoryWidget> createState() => _FocusHistoryWidgetState();
}

class _FocusHistoryWidgetState extends ConsumerState<FocusHistoryWidget> {
  _HistoryFilter _filter = _HistoryFilter.all;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final sessions = ref.watch(focusSessionsProvider.select((s) => s.sessions));
    final loading = ref.watch(focusSessionsProvider.select((s) => s.loading));
    final error = ref.watch(
      focusSessionsProvider.select((s) => s.sessionsError),
    );
    final habits = ref.watch(myHabitsProvider).value ?? const <UserHabit>[];
    final timeZone = ref.watch(profileTimeZoneProvider);
    final now = utcFromMs(ref.read(focusNowMsProvider)());
    final records = sessions.where((s) => s.mode == FocusMode.focus).toList();
    final filtered = switch (_filter) {
      _HistoryFilter.all => records,
      _HistoryFilter.timer =>
        records.where((r) => r.kind == FocusKind.timer).toList(),
      _HistoryFilter.stopwatch =>
        records.where((r) => r.kind == FocusKind.stopwatch).toList(),
    };
    final names = {for (final habit in habits) habit.templateId: habit.name};

    final Widget body;
    if (records.isEmpty && loading) {
      body = const UiSkeletonList(rows: 3, rowHeight: 56);
    } else if (records.isEmpty && error != null) {
      body = UiEmptyState(
        message: error,
        actionLabel: 'Retry',
        onAction: () =>
            ref.read(focusSessionsProvider.notifier).fetchSessions(),
      );
    } else if (filtered.isEmpty) {
      body = UiEmptyState(
        icon: FontAwesomeIcons.clockRotateLeft,
        message: records.isEmpty
            ? 'No saved sessions yet.'
            : 'No ${_filterLabel(_filter).toLowerCase()} runs found.',
        detail: records.isEmpty
            ? 'Completed timer runs and stopwatch sessions will be saved here.'
            : 'Try selecting another filter.',
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s2_5,
        children: [
          for (final session in filtered)
            _HistoryRow(
              session: session,
              habitName: session.templateId == null
                  ? null
                  : names[session.templateId],
              timeZone: timeZone,
              now: now,
              onDelete: () => ref
                  .read(focusSessionsProvider.notifier)
                  .deleteSession(session.id),
            ),
        ],
      );
    }

    return UiSectionCard(
      heading: 'Session History',
      count: records.isEmpty ? null : '${records.length}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s2_5,
        children: [
          if (records.isNotEmpty)
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: ui.border.withValues(alpha: 0.6)),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: UiSpace.s2),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: UiTabs(
                    variant: UiTabsVariant.pill,
                    compact: true,
                    tabs: [
                      for (final filter in _HistoryFilter.values)
                        UiTab(label: _filterLabel(filter)),
                    ],
                    selectedIndex: _filter.index,
                    onChanged: (index) =>
                        setState(() => _filter = _HistoryFilter.values[index]),
                  ),
                ),
              ),
            ),
          body,
        ],
      ),
    );
  }

  String _filterLabel(_HistoryFilter filter) {
    return switch (filter) {
      _HistoryFilter.all => 'All',
      _HistoryFilter.timer => 'Timer',
      _HistoryFilter.stopwatch => 'Stopwatch',
    };
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({
    required this.session,
    required this.habitName,
    required this.timeZone,
    required this.now,
    required this.onDelete,
  });

  final FocusSessionResponse session;
  final String? habitName;
  final String timeZone;
  final DateTime now;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final isTimer = session.kind == FocusKind.timer;
    final title = habitName ?? (isTimer ? 'Focus Session' : 'Stopwatch Run');
    return UiCard(
      size: UiCardSize.sm,
      child: Row(
        spacing: UiSpace.s2_5,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isTimer ? ui.accentMuted : ui.surfaceOverlay,
              borderRadius: UiRadius.brLg,
              border: Border.all(color: ui.border),
            ),
            child: FaIcon(
              isTimer ? FontAwesomeIcons.clock : FontAwesomeIcons.stopwatch,
              size: UiIconSize.compact,
              color: isTimer ? ui.accent : ui.textSecondary,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UiText(
                  title,
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                  maxLines: 1,
                  color: ui.text,
                ),
                UiText(
                  [
                    formatRelativeTime(
                      session.endedAt,
                      now: now,
                      timeZone: timeZone,
                      style: RelativeTimeStyle.focusHistory,
                    ),
                    if (isTimer && !session.completed) 'Ended early',
                  ].join(' · '),
                  size: UiTextSize.s10,
                  weight: UiWeight.medium,
                  color: ui.textMuted,
                ),
              ],
            ),
          ),
          UiBadge(
            label: formatDuration(session.durationSeconds),
            variant: UiBadgeVariant.neutral,
          ),
          UiButton(
            iconOnly: true,
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.xs,
            semanticLabel: 'Delete record',
            leftIcon: FaIcon(
              FontAwesomeIcons.trash,
              size: UiIconSize.xs,
              color: ui.textMuted,
            ),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
