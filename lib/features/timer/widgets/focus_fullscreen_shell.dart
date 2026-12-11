import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_wakelock_provider.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_pet.dart';
import 'package:upfler_mobile/features/timer/widgets/odometer_clock.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class FocusExpandButton extends StatelessWidget {
  const FocusExpandButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return UiButton(
      key: const Key('focus-expand'),
      iconOnly: true,
      variant: UiButtonVariant.ghost,
      shape: UiButtonShape.pill,
      semanticLabel: 'Full screen',
      leftIcon: FaIcon(
        FontAwesomeIcons.expand,
        size: UiIconSize.md,
        color: context.ui.textMuted,
      ),
      onPressed: onPressed,
    );
  }
}

class FocusClockCard extends StatelessWidget {
  const FocusClockCard({
    required this.onExpand,
    required this.child,
    super.key,
  });

  final VoidCallback onExpand;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl3,
        border: Border.all(color: ui.border),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: UiSpace.s5,
              vertical: UiSpace.s8,
            ),
            child: Center(child: child),
          ),
          Positioned(
            top: UiSpace.s2,
            right: UiSpace.s2,
            child: FocusExpandButton(onPressed: onExpand),
          ),
        ],
      ),
    );
  }
}

class FocusFullscreenProgress {
  const FocusFullscreenProgress({required this.value, required this.color});

  final double value;
  final Color color;
}

class FocusFullscreenShell extends ConsumerStatefulWidget {
  const FocusFullscreenShell({
    required this.title,
    required this.status,
    required this.clockSeconds,
    required this.controls,
    this.subtitle,
    this.reserveHours = false,
    this.progress,
    this.note,
    super.key,
  });

  final String title;
  final String? subtitle;
  final FocusPetStatus status;
  final int clockSeconds;
  final bool reserveHours;
  final FocusFullscreenProgress? progress;
  final String? note;
  final Widget controls;

  @override
  ConsumerState<FocusFullscreenShell> createState() =>
      _FocusFullscreenShellState();
}

class _FocusFullscreenShellState extends ConsumerState<FocusFullscreenShell> {
  late final FocusWakelock _wakelock;
  bool _awake = false;

  @override
  void initState() {
    super.initState();
    _wakelock = ref.read(focusWakelockProvider);
    unawaited(
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky),
    );
    _syncWakelock();
  }

  @override
  void didUpdateWidget(FocusFullscreenShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncWakelock();
  }

  @override
  void dispose() {
    if (_awake) {
      unawaited(_wakelock.keepAwake(false));
    }
    unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
    super.dispose();
  }

  void _syncWakelock() {
    final awake = widget.status == FocusPetStatus.running;
    if (awake == _awake) {
      return;
    }
    _awake = awake;
    unawaited(_wakelock.keepAwake(awake));
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final pet = ref.watch(petsProvider.select((s) => s.primary));
    final rawSubtitle = widget.subtitle?.trim();
    final subtitle =
        rawSubtitle == null ||
            rawSubtitle.isEmpty ||
            rawSubtitle.toLowerCase() == widget.title.trim().toLowerCase()
        ? null
        : rawSubtitle;
    final note = widget.note;
    final progress = widget.progress;
    return Material(
      color: ui.base,
      child: SafeArea(
        minimum: const EdgeInsets.all(UiSpace.s4),
        child: Column(
          children: [
            Row(
              spacing: UiSpace.s3,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UiText(
                        widget.title.toUpperCase(),
                        size: UiTextSize.xs,
                        weight: UiWeight.semibold,
                        tracking: UiTracking.wider,
                        color: ui.textMuted,
                      ),
                      if (subtitle != null)
                        UiText(
                          subtitle,
                          size: UiTextSize.sm,
                          weight: UiWeight.semibold,
                          color: ui.text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                UiButton(
                  key: const Key('focus-exit'),
                  iconOnly: true,
                  variant: UiButtonVariant.outline,
                  shape: UiButtonShape.pill,
                  semanticLabel: 'Exit full screen',
                  leftIcon: FaIcon(
                    FontAwesomeIcons.compress,
                    size: UiIconSize.lg,
                    color: ui.textMuted,
                  ),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ],
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final landscape =
                      constraints.maxWidth > constraints.maxHeight;
                  final clockWidth =
                      constraints.maxWidth * (landscape ? 0.55 : 0.92);
                  final clockHeight =
                      constraints.maxHeight * (landscape ? 0.5 : 0.3);
                  final petSize = math.min(
                    constraints.maxHeight * (landscape ? 0.4 : 0.22),
                    UiSpace.s48,
                  );
                  final clockBlock = Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: UiSpace.s5,
                    children: [
                      SizedBox(
                        width: clockWidth,
                        height: clockHeight,
                        child: FittedBox(
                          child: OdometerClock(
                            totalSeconds: widget.clockSeconds,
                            reserveHours: widget.reserveHours,
                          ),
                        ),
                      ),
                      if (progress != null)
                        SizedBox(
                          width: math.min(clockWidth * 0.8, UiSpace.s60 * 2),
                          child: UiProgressCapsule(
                            value: progress.value,
                            max: 1,
                            size: UiProgressCapsuleSize.sm,
                            color: progress.color,
                          ),
                        ),
                      if (note != null)
                        UiText(
                          note,
                          size: UiTextSize.sm,
                          weight: UiWeight.semibold,
                          color: ui.textMuted,
                        ),
                    ],
                  );
                  final children = [
                    if (pet != null)
                      FocusPet(pet: pet, status: widget.status, size: petSize),
                    clockBlock,
                  ];
                  return Center(
                    child: landscape
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: UiSpace.s10,
                            children: children,
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: UiSpace.s8,
                            children: children,
                          ),
                  );
                },
              ),
            ),
            widget.controls,
          ],
        ),
      ),
    );
  }
}
