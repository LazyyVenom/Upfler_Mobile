import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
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
import 'package:upfler_mobile/features/habits/widgets/habit_take_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/template_bookmark_button.dart';
import 'package:upfler_mobile/features/near/providers/near_providers.dart';
import 'package:upfler_mobile/features/near/widgets/near_link.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';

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
    final today = todayKey(timeZone, now: ref.watch(clockProvider)());
    final isOwn = widget.username == null || widget.username == viewer;
    final template = ref.watch(habitTemplateProvider(widget.habitId));
    final myHabits = ref.watch(myHabitsProvider);
    final period =
        _period ?? AnalyticsPeriod(year: int.parse(today.substring(0, 4)));
    final ownHabit = _findHabit(myHabits.value, widget.habitId);
    final templateValue = template.value;

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: Column(
          children: [
            _TopBar(
              title: templateValue?.name ?? 'Habit',
              onBack: _goBack,
              trailing: templateValue == null
                  ? null
                  : TemplateBookmarkButton(templateId: widget.habitId),
            ),
            Expanded(
              child: RefreshIndicator(
                color: ui.accent,
                onRefresh: () => _refresh(isOwn),
                child: ListView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(
                    UiSpace.s4,
                    UiSpace.s4,
                    UiSpace.s4,
                    UiSpace.s8,
                  ),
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
                        template: templateValue,
                      ),
                      if (!isOwn && myHabits.hasValue)
                        ownHabit == null
                            ? _AdoptButton(template: templateValue)
                            : _spaced(_TrackedCard(templateId: widget.habitId)),
                      if (_statsVisible(isOwn, myHabits, ownHabit)) ...[
                        _spaced(
                          PeriodSelector(
                            period: period,
                            todayYear: int.parse(today.substring(0, 4)),
                            todayMonth: int.parse(today.substring(5, 7)),
                            onChanged: (next) => setState(() => _period = next),
                          ),
                        ),
                        _spaced(
                          HabitStatsSection(
                            habitId: widget.habitId,
                            username: widget.username,
                            period: period,
                            today: today,
                            unitAbbreviation: templateValue.unitAbbreviation,
                          ),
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
    required AsyncValue<List<UserHabit>> habits,
    required UserHabit? ownHabit,
    required HabitTemplate template,
  }) {
    if (!isOwn) {
      return const [];
    }
    final habitsValue = habits.value;
    if (habitsValue == null) {
      final error = habits.error;
      if (error != null) {
        return [
          _spaced(
            UiFailureInline(
              error: error,
              onRetry: () => ref.invalidate(myHabitsProvider),
            ),
          ),
        ];
      }
      return [_spaced(const UiSkeleton(height: 120))];
    }
    if (ownHabit == null) {
      return [_AdoptButton(template: template)];
    }
    return [
      _spaced(HabitProgressCard(habit: ownHabit)),
      if (ownHabit.publishingType == PublishingType.public)
        NearHabitLink(templateId: template.id),
      _RecentLogsCard(
        templateId: template.id,
        unitAbbreviation: template.unitAbbreviation,
      ),
    ];
  }

  bool _statsVisible(
    bool isOwn,
    AsyncValue<List<UserHabit>> habits,
    UserHabit? ownHabit,
  ) {
    if (!isOwn) {
      return true;
    }
    return habits.hasValue && ownHabit != null;
  }

  Widget _templateFallback(
    BuildContext context,
    AsyncValue<HabitTemplate> template,
  ) {
    if (template.hasError) {
      return UiFailureInline(
        error: template.error,
        onRetry: () => ref.invalidate(habitTemplateProvider(widget.habitId)),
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
      context.go(todayTabPath('habits'));
    }
  }

  Future<void> _refresh(bool isOwn) async {
    ref.invalidate(habitStatsProvider);
    ref.invalidate(habitLogsProvider);
    ref.invalidate(nearHabitCountProvider);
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

Widget _spaced(Widget child) => Padding(
  padding: const EdgeInsets.only(top: UiSpace.s4),
  child: child,
);

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title, required this.onBack, this.trailing});

  final String title;
  final VoidCallback onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.fromLTRB(
        UiSpace.s2,
        UiSpace.s2,
        UiSpace.s4,
        UiSpace.s2,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: ui.border)),
      ),
      child: Row(
        spacing: UiSpace.s2,
        children: [
          UiButton(
            iconOnly: true,
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.sm,
            leftIcon: FaIcon(
              FontAwesomeIcons.arrowLeft,
              size: UiIconSize.md,
              color: ui.text,
            ),
            onPressed: onBack,
            semanticLabel: 'Back',
          ),
          Expanded(
            child: UiText(
              title,
              size: UiTextSize.base,
              weight: UiWeight.bold,
              color: ui.text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class _AdoptButton extends StatelessWidget {
  const _AdoptButton({required this.template});

  final HabitTemplate template;

  @override
  Widget build(BuildContext context) {
    return _spaced(
      UiButton(
        label: 'Add habit',
        leftIcon: const FaIcon(FontAwesomeIcons.plus),
        fullWidth: true,
        onPressed: () => showHabitTakeSheet(context, template),
      ),
    );
  }
}

class _RecentLogsCard extends ConsumerWidget {
  const _RecentLogsCard({required this.templateId, this.unitAbbreviation});

  final String templateId;
  final String? unitAbbreviation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final logs = ref.watch(habitLogsProvider(templateId));
    if (!logs.hasError && (logs.value?.isEmpty ?? false)) {
      return const SizedBox.shrink();
    }
    return _spaced(
      UiCard(
        size: UiCardSize.md,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: UiSpace.s3,
          children: [
            Row(
              spacing: UiSpace.s2,
              children: [
                FaIcon(
                  FontAwesomeIcons.clockRotateLeft,
                  size: UiIconSize.md,
                  color: ui.accent,
                ),
                UiText(
                  'Recent Logs',
                  size: UiTextSize.base,
                  weight: UiWeight.bold,
                  color: ui.text,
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
    );
  }
}

class _TrackedCard extends StatelessWidget {
  const _TrackedCard({required this.templateId});

  final String templateId;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      size: UiCardSize.md,
      child: Row(
        spacing: UiSpace.s3,
        children: [
          FaIcon(
            FontAwesomeIcons.circleCheck,
            size: UiIconSize.md,
            color: ui.success,
          ),
          Expanded(
            child: UiText(
              'You track this habit',
              size: UiTextSize.sm,
              weight: UiWeight.medium,
              color: ui.text,
            ),
          ),
          UiButton(
            label: 'Open yours',
            variant: UiButtonVariant.outline,
            size: UiButtonSize.sm,
            onPressed: () =>
                context.push(tabPath(context, 'habits/$templateId')),
          ),
        ],
      ),
    );
  }
}
