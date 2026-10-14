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
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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
      spacing: UiSpace.s3,
      children: [
        Row(
          children: [
            Expanded(
              child: UiText(
                widget.tier.chestName,
                size: UiTextSize.sm,
                weight: UiWeight.bold,
                color: ui.textHeading,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: UiSpace.s2_5,
                vertical: UiSpace.s0_5,
              ),
              decoration: BoxDecoration(
                color: ui.surfaceRaised,
                borderRadius: UiRadius.brLg,
                border: Border.all(color: ui.border),
              ),
              child: UiText(
                'x$available',
                size: UiTextSize.xs,
                weight: UiWeight.bold,
                color: ui.text,
              ),
            ),
          ],
        ),
        if (!revealing)
          Column(
            spacing: UiSpace.s4,
            children: [
              GestureDetector(
                onTap: _stage == _OpenStage.ready ? _startOpening : null,
                child: ChestView(tier: widget.tier, state: _lid, size: 140),
              ),
              if (error != null)
                UiText(
                  error,
                  align: TextAlign.center,
                  size: UiTextSize.xs,
                  color: ui.danger,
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
      spacing: UiSpace.s2,
      children: [
        if (unlocks > 0 && allFlipped)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(UiSpace.s2),
            decoration: BoxDecoration(
              color: ui.success.withValues(alpha: 0.1),
              borderRadius: UiRadius.brXl,
              border: Border.all(color: ui.success.withValues(alpha: 0.25)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: UiSpace.s2,
              children: [
                FaIcon(
                  FontAwesomeIcons.wandSparkles,
                  size: UiIconSize.sm,
                  color: ui.success,
                ),
                UiText(
                  '$unlocks New Item${unlocks > 1 ? 's' : ''} Unlocked!',
                  size: UiTextSize.xs,
                  weight: UiWeight.bold,
                  color: ui.success,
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
            UiButton(
              iconOnly: true,
              variant: UiButtonVariant.outline,
              size: UiButtonSize.xs,
              leftIcon: const FaIcon(
                FontAwesomeIcons.chevronLeft,
                size: UiIconSize.xs,
              ),
              onPressed: _activeIndex > 0
                  ? () => setState(() => _activeIndex -= 1)
                  : null,
              semanticLabel: 'Previous card',
            ),
            Row(
              spacing: UiSpace.s1_5,
              children: [
                for (var idx = 0; idx < total; idx++)
                  GestureDetector(
                    onTap: () => setState(() => _activeIndex = idx),
                    child: AnimatedContainer(
                      duration: UiMotion.normal,
                      width: idx == _activeIndex ? UiSpace.s4 : UiSpace.s1_5,
                      height: UiSpace.s1_5,
                      decoration: BoxDecoration(
                        color: idx == _activeIndex
                            ? ui.text
                            : _flipped.contains(idx)
                            ? ui.success.withValues(alpha: 0.8)
                            : ui.border,
                        borderRadius: UiRadius.brFull,
                      ),
                    ),
                  ),
              ],
            ),
            UiButton(
              iconOnly: true,
              variant: UiButtonVariant.outline,
              size: UiButtonSize.xs,
              leftIcon: const FaIcon(
                FontAwesomeIcons.chevronRight,
                size: UiIconSize.xs,
              ),
              onPressed: _activeIndex < total - 1
                  ? () => setState(() => _activeIndex += 1)
                  : null,
              semanticLabel: 'Next card',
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
