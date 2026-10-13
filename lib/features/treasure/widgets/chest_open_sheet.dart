import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/treasure/models/chest_opening_result.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';
import 'package:upfler_mobile/features/treasure/widgets/chest_view.dart';
import 'package:upfler_mobile/features/treasure/widgets/collectible_card_view.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

enum _OpenStage { ready, opening, revealing }

const _lidSettleDelay = Duration(milliseconds: 280);
const _minimumOpeningDelay = Duration(milliseconds: 800);
const _stackCardWidth = 230.0;
const _stackCardHeight = 330.0;

class ChestOpenSheet extends ConsumerStatefulWidget {
  const ChestOpenSheet({required this.tier, super.key});

  final ChestTier tier;

  @override
  ConsumerState<ChestOpenSheet> createState() => _ChestOpenSheetState();
}

class _ChestOpenSheetState extends ConsumerState<ChestOpenSheet> {
  _OpenStage _stage = _OpenStage.ready;
  ChestLidState _lid = ChestLidState.closed;
  ChestOpeningResult? _result;
  int _activeIndex = 0;
  final Set<int> _flipped = {};
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  Future<void> _startOpening() async {
    final available = ref.read(treasureProvider).chestCount(widget.tier);
    if (available <= 0 || _stage == _OpenStage.opening) {
      return;
    }
    setState(() {
      _stage = _OpenStage.opening;
      _lid = ChestLidState.opening;
    });
    unawaited(
      Future<void>.delayed(_lidSettleDelay, () {
        if (!_disposed && _stage == _OpenStage.opening) {
          setState(() => _lid = ChestLidState.open);
        }
      }),
    );
    final minimum = Future<void>.delayed(_minimumOpeningDelay);
    final result = await ref
        .read(treasureProvider.notifier)
        .openChest(widget.tier);
    await minimum;
    if (_disposed) {
      return;
    }
    if (result == null) {
      setState(() {
        _lid = ChestLidState.closed;
        _stage = _OpenStage.ready;
      });
      return;
    }
    setState(() {
      _result = result;
      _activeIndex = 0;
      _flipped.clear();
      _stage = _OpenStage.revealing;
    });
  }

  void _flip(int index) {
    if (_result == null || _flipped.contains(index)) {
      return;
    }
    setState(() => _flipped.add(index));
  }

  void _handleCardTap() {
    final result = _result;
    if (result == null) {
      return;
    }
    if (!_flipped.contains(_activeIndex)) {
      _flip(_activeIndex);
    } else if (_activeIndex == result.drawn.length - 1) {
      Navigator.of(context).pop();
    } else {
      setState(() => _activeIndex += 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final treasure = ref.watch(treasureProvider);
    final available = treasure.chestCount(widget.tier);
    final error = treasure.error;
    final result = _result;
    final revealing = _stage == _OpenStage.revealing && result != null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 12,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.tier.chestName,
                style: uiTextStyle(
                  context,
                  fontSize: 14,
                  lineHeight: 20,
                  color: ui.textHeading,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: ui.surfaceRaised,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: ui.border),
              ),
              child: Text(
                'x$available',
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.text,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        if (!revealing)
          Column(
            spacing: 16,
            children: [
              GestureDetector(
                onTap: _stage == _OpenStage.ready ? _startOpening : null,
                child: ChestView(tier: widget.tier, state: _lid, size: 140),
              ),
              if (error != null)
                Text(
                  error,
                  textAlign: TextAlign.center,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.danger,
                  ),
                ),
              UiButton(
                label: _stage == _OpenStage.opening
                    ? 'Opening...'
                    : available > 0
                    ? 'Open Chest'
                    : 'No Chests Left',
                variant: UiButtonVariant.dark,
                fullWidth: true,
                onPressed: available > 0 && _stage != _OpenStage.opening
                    ? _startOpening
                    : null,
              ),
            ],
          ),
        if (revealing) _buildReveal(context, result),
      ],
    );
  }

  Widget _buildReveal(BuildContext context, ChestOpeningResult result) {
    final ui = context.ui;
    final total = result.drawn.length;
    final allFlipped = _flipped.length >= total;
    final unlocks = result.newUnlocks.length;

    return Column(
      spacing: 8,
      children: [
        if (unlocks > 0 && allFlipped)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: ui.success.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ui.success.withValues(alpha: 0.25)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [
                FaIcon(
                  FontAwesomeIcons.wandSparkles,
                  size: 12,
                  color: ui.success,
                ),
                Text(
                  '$unlocks New Item${unlocks > 1 ? 's' : ''} Unlocked!',
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.success,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        SizedBox(
          width: _stackCardWidth,
          height: _stackCardHeight,
          child: Stack(children: _stackChildren(result)),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _StepButton(
              icon: FontAwesomeIcons.chevronLeft,
              enabled: _activeIndex > 0,
              onPressed: () => setState(() => _activeIndex -= 1),
            ),
            Row(
              spacing: 6,
              children: [
                for (var idx = 0; idx < total; idx++)
                  GestureDetector(
                    onTap: () => setState(() => _activeIndex = idx),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: idx == _activeIndex ? 16 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: idx == _activeIndex
                            ? ui.text
                            : _flipped.contains(idx)
                            ? ui.success.withValues(alpha: 0.8)
                            : ui.border,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
              ],
            ),
            _StepButton(
              icon: FontAwesomeIcons.chevronRight,
              enabled: _activeIndex < total - 1,
              onPressed: () => setState(() => _activeIndex += 1),
            ),
          ],
        ),
      ],
    );
  }

  List<Widget> _stackChildren(ChestOpeningResult result) {
    final entries = <({int zIndex, Widget child})>[];
    for (var idx = 0; idx < result.drawn.length; idx++) {
      final drawn = result.drawn[idx];
      final offset = idx - _activeIndex;
      final isCurrent = offset == 0;
      final isFlipped = _flipped.contains(idx);

      var padTop = 0.0;
      var scale = 1.0;
      var opacity = 1.0;
      var zIndex = 10;
      if (offset == 0) {
        zIndex = 30;
      } else if (offset > 0 && offset <= 2) {
        padTop = offset * 7.0;
        scale = 1 - offset * 0.04;
        opacity = 0.85 - offset * 0.2;
        zIndex = 30 - offset;
      } else if (offset < 0) {
        padTop = offset * 14.0;
        scale = math.max(0.92, 1 + offset * 0.03);
        zIndex = 35 + offset;
        opacity = 0;
      } else {
        padTop = 16;
        scale = 0.88;
        zIndex = 1;
        opacity = 0;
      }

      entries.add((
        zIndex: zIndex,
        child: Positioned.fill(
          child: IgnorePointer(
            ignoring: !isCurrent,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 320),
              curve: Curves.easeOutCubic,
              opacity: opacity,
              child: AnimatedPadding(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                padding: EdgeInsets.only(top: padTop),
                child: AnimatedScale(
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutCubic,
                  scale: scale,
                  child: Center(
                    child: CollectibleCardView(
                      card: drawn.card,
                      currentCount: isFlipped
                          ? drawn.newCount
                          : drawn.previousCount,
                      isUnlocked: isFlipped
                          ? drawn.newCount >= drawn.card.requiredCount
                          : drawn.previousCount >= drawn.card.requiredCount,
                      isFlipped: isFlipped,
                      isInteractive: isCurrent,
                      onFlip: () => _flip(idx),
                      onTap: isCurrent ? _handleCardTap : null,
                      size: CollectibleCardSize.md,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ));
    }
    entries.sort((a, b) => a.zIndex.compareTo(b.zIndex));
    return [for (final entry in entries) entry.child];
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.enabled,
    required this.onPressed,
  });

  final FaIconData icon;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return UiButton(
      iconOnly: true,
      variant: UiButtonVariant.outline,
      size: UiButtonSize.xs,
      leftIcon: FaIcon(icon, size: 10),
      onPressed: enabled ? onPressed : null,
      semanticLabel: 'Step',
    );
  }
}
