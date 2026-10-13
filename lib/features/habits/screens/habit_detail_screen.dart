import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/analytics/models/analytics_period.dart';
import 'package:upfler_mobile/features/analytics/providers/habit_stats_provider.dart';
import 'package:upfler_mobile/features/analytics/widgets/period_selector.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/habit_logs_provider.dart';
import 'package:upfler_mobile/features/habits/providers/habit_template_provider.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_detail_header.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_history_log_list.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_progress_card.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_stats_section.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class HabitDetailScreen extends ConsumerStatefulWidget {
  const HabitDetailScreen({super.key, required this.habitId, this.username});

  final String habitId;
  final String? username;

  @override
  ConsumerState<HabitDetailScreen> createState() => _HabitDetailScreenState();
}

class _HabitDetailScreenState extends ConsumerState<HabitDetailScreen> {
  AnalyticsPeriod? _period;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final viewer = ref.watch(currentUsernameProvider);
    final timeZone = ref.watch(profileTimeZoneProvider);
    final today = todayKey(timeZone);
    final isOwn = widget.username == null || widget.username == viewer;
    final template = ref.watch(habitTemplateProvider(widget.habitId));
    final myHabits = isOwn ? ref.watch(myHabitsProvider) : null;
    final period =
        _period ?? AnalyticsPeriod(year: int.parse(today.substring(0, 4)));
    final ownHabit = _findHabit(myHabits?.value, widget.habitId);
    final templateValue = template.value;

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: Column(
          children: [
            _TopBar(title: templateValue?.name ?? 'Habit', onBack: _goBack),
            Expanded(
              child: RefreshIndicator(
                color: ui.accent,
                onRefresh: () => _refresh(isOwn),
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                  children: [
                    if (templateValue == null)
                      _templateFallback(context, template)
                    else ...[
                      HabitDetailHeader(template: templateValue),
                      ..._ownSections(
                        context,
                        isOwn: isOwn,
                        habits: myHabits,
                        ownHabit: ownHabit,
                        templateId: widget.habitId,
                        unitAbbreviation: templateValue.unitAbbreviation,
                      ),
                      if (_statsVisible(isOwn, myHabits, ownHabit)) ...[
                        PeriodSelector(
                          period: period,
                          todayYear: int.parse(today.substring(0, 4)),
                          todayMonth: int.parse(today.substring(5, 7)),
                          onChanged: (next) => setState(() => _period = next),
                        ),
                        HabitStatsSection(
                          habitId: widget.habitId,
                          username: widget.username,
                          period: period,
                          today: today,
                          unitAbbreviation: templateValue.unitAbbreviation,
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _ownSections(
    BuildContext context, {
    required bool isOwn,
    required AsyncValue<List<UserHabit>>? habits,
    required UserHabit? ownHabit,
    required String templateId,
    required String? unitAbbreviation,
  }) {
    final ui = context.ui;
    if (!isOwn) {
      return const [];
    }
    final habitsValue = habits?.value;
    if (habitsValue == null) {
      final error = habits?.error;
      if (error != null) {
        return [
          _Message(
            text: apiErrorMessage(error, 'Failed to load your habits.'),
            color: ui.danger,
          ),
        ];
      }
      return const [UiSkeleton(height: 120)];
    }
    if (ownHabit == null) {
      return [_Message(text: 'Available to adopt', color: ui.textMuted)];
    }
    return [
      HabitProgressCard(habit: ownHabit),
      UiCard(
        size: UiCardSize.md,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Row(
              spacing: 8,
              children: [
                FaIcon(
                  FontAwesomeIcons.clockRotateLeft,
                  size: 13,
                  color: ui.accent,
                ),
                Text(
                  'Recent Logs',
                  style: uiTextStyle(
                    context,
                    fontSize: 15,
                    lineHeight: 20,
                    color: ui.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            HabitHistoryLogList(
              templateId: templateId,
              unitAbbreviation: unitAbbreviation,
            ),
          ],
        ),
      ),
    ];
  }

  bool _statsVisible(
    bool isOwn,
    AsyncValue<List<UserHabit>>? habits,
    UserHabit? ownHabit,
  ) {
    if (!isOwn) {
      return true;
    }
    return habits != null && habits.hasValue && ownHabit != null;
  }

  Widget _templateFallback(
    BuildContext context,
    AsyncValue<HabitTemplate> template,
  ) {
    final ui = context.ui;
    if (template.hasError) {
      final notFound = statusOf(template.error!) == 404;
      return _Message(
        text: notFound
            ? 'Habit template not found.'
            : apiErrorMessage(
                template.error!,
                'Failed to load habit template.',
              ),
        color: ui.textMuted,
      );
    }
    return const UiSkeleton(height: 160);
  }

  UserHabit? _findHabit(List<UserHabit>? habits, String templateId) {
    if (habits == null) {
      return null;
    }
    for (final habit in habits) {
      if (habit.templateId == templateId) {
        return habit;
      }
    }
    return null;
  }

  void _goBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/habits');
    }
  }

  Future<void> _refresh(bool isOwn) async {
    ref.invalidate(habitStatsProvider);
    ref.invalidate(habitLogsProvider);
    await Future.wait<void>([
      ref
          .refresh(habitTemplateProvider(widget.habitId).future)
          .then<void>((_) {}, onError: (_) {}),
      if (isOwn)
        ref
            .refresh(myHabitsProvider.future)
            .then<void>((_) {}, onError: (_) {}),
    ]);
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: ui.border)),
      ),
      child: Row(
        spacing: 8,
        children: [
          UiButton(
            iconOnly: true,
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.sm,
            leftIcon: FaIcon(
              FontAwesomeIcons.arrowLeft,
              size: 14,
              color: ui.text,
            ),
            onPressed: onBack,
            semanticLabel: 'Back',
          ),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 16,
                lineHeight: 22,
                color: ui.text,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        text,
        style: uiTextStyle(context, fontSize: 12, lineHeight: 16, color: color),
      ),
    );
  }
}
