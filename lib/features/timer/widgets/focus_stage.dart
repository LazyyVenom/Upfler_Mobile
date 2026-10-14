import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_timer_provider.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/features/timer/widgets/custom_duration_sheet.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_celebration_card.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_settings_sheet.dart';
import 'package:upfler_mobile/features/timer/widgets/habit_attach_control.dart';
import 'package:upfler_mobile/features/timer/widgets/odometer_clock.dart';
import 'package:upfler_mobile/features/timer/widgets/timer_pill_button.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';

const _customTabIndex = 3;

class FocusStage extends ConsumerWidget {
  const FocusStage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final timer = ref.watch(focusTimerProvider);
    final notifier = ref.read(focusTimerProvider.notifier);
    final habits = ref.watch(focusHabitsProvider).value ?? const <UserHabit>[];
    final isBreak = timer.mode != FocusMode.focus;
    final totalSeconds = timer.durationMinutes * 60;
    final durationLocked = timer.isRunning || timer.sessionStartedAt != null;
    final isStarted = timer.timeLeftSeconds < totalSeconds;
    final progress = totalSeconds > 0
        ? ((totalSeconds - timer.timeLeftSeconds) / totalSeconds).clamp(
            0.0,
            1.0,
          )
        : 0.0;
    final presetIndex = focusPresetMinutes.indexOf(timer.durationMinutes);

    final String primaryLabel;
    final TimerPillTone primaryTone;
    final FaIconData primaryIcon;
    if (timer.isRunning) {
      primaryLabel = 'Pause';
      primaryTone = TimerPillTone.neutral;
      primaryIcon = FontAwesomeIcons.pause;
    } else {
      primaryLabel = isBreak
          ? 'Start Break'
          : isStarted
          ? 'Resume'
          : 'Start';
      primaryTone = isBreak ? TimerPillTone.success : TimerPillTone.accent;
      primaryIcon = FontAwesomeIcons.play;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: UiSpace.s6,
            vertical: UiSpace.s12,
          ),
          decoration: BoxDecoration(
            color: ui.surfaceRaised,
            borderRadius: UiRadius.brXl3,
            border: Border.all(color: ui.border),
          ),
          child: Column(
            spacing: UiSpace.s8,
            children: [
              OdometerClock(totalSeconds: timer.timeLeftSeconds),
              SizedBox(
                width: UiSpace.s60,
                child: UiProgressCapsule(
                  value: progress,
                  max: 1,
                  size: UiProgressCapsuleSize.xs,
                  color: isBreak ? ui.success : ui.accent,
                ),
              ),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: UiSpace.s3,
                runSpacing: UiSpace.s3,
                children: [
                  TimerPillButton(
                    label: primaryLabel,
                    tone: primaryTone,
                    minWidth: 170,
                    icon: FaIcon(
                      primaryIcon,
                      size: UiIconSize.md,
                      color: primaryTone == TimerPillTone.neutral
                          ? ui.text
                          : primaryTone == TimerPillTone.success
                          ? ui.textInverse
                          : ui.accentContrast,
                    ),
                    onPressed: timer.isRunning
                        ? notifier.pause
                        : notifier.start,
                  ),
                  if (isBreak && !timer.isRunning)
                    UiButton(
                      label: 'Skip Break',
                      variant: UiButtonVariant.outline,
                      leftIcon: FaIcon(
                        FontAwesomeIcons.forward,
                        size: UiIconSize.sm,
                        color: ui.textMuted,
                      ),
                      onPressed: notifier.skipBreak,
                    ),
                ],
              ),
            ],
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: UiSpace.s2_5,
          runSpacing: UiSpace.s2_5,
          children: [
            Opacity(
              opacity: durationLocked ? 0.4 : 1,
              child: IgnorePointer(
                ignoring: durationLocked,
                child: UiTabs(
                  variant: UiTabsVariant.pill,
                  compact: true,
                  tabs: [
                    for (final minutes in focusPresetMinutes)
                      UiTab(label: '${minutes}m'),
                    UiTab(
                      label: presetIndex < 0
                          ? '${timer.durationMinutes}m'
                          : 'Custom',
                    ),
                  ],
                  selectedIndex: presetIndex < 0
                      ? _customTabIndex
                      : presetIndex,
                  onChanged: (index) {
                    if (index == _customTabIndex) {
                      showCustomDurationSheet(
                        context,
                        initialMinutes: timer.durationMinutes,
                        onSet: notifier.setCustomMinutes,
                      );
                    } else {
                      notifier.setCustomMinutes(focusPresetMinutes[index]);
                    }
                  },
                ),
              ),
            ),
            IntrinsicWidth(
              child: HabitAttachControl(
                habits: habits,
                selectedHabitId: timer.selectedHabitId,
                onSelect: notifier.selectHabit,
              ),
            ),
            IntrinsicWidth(
              child: UiButton(
                iconOnly: true,
                variant: UiButtonVariant.outline,
                size: UiButtonSize.md,
                semanticLabel: 'Timer settings',
                leftIcon: FaIcon(
                  FontAwesomeIcons.gear,
                  size: UiIconSize.md,
                  color: ui.textMuted,
                ),
                onPressed: () => showFocusSettingsSheet(context),
              ),
            ),
          ],
        ),
        if (timer.lastCelebration != null)
          FocusCelebrationCard(
            celebration: timer.lastCelebration!,
            onDismiss: notifier.dismissCelebration,
          ),
      ],
    );
  }
}
