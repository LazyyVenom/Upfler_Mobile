import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_text.dart';

class UiRewardBurstItem {
  const UiRewardBurstItem({required this.icon, required this.label});

  final FaIconData icon;
  final String label;
}

class UiRewardBurst extends StatefulWidget {
  const UiRewardBurst({
    super.key,
    required this.items,
    this.emphasized = false,
    this.onDone,
  });

  static const Duration duration = Duration(milliseconds: 1200);
  static const Duration emphasizedDuration = Duration(milliseconds: 1800);
  static const double rise = 40;

  final List<UiRewardBurstItem> items;
  final bool emphasized;
  final VoidCallback? onDone;

  static void show(
    BuildContext context, {
    required List<UiRewardBurstItem> items,
    bool emphasized = false,
    bool anchored = true,
  }) {
    if (items.isEmpty || !context.mounted) return;
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;
    final overlayBox = overlay.context.findRenderObject();
    if (overlayBox is! RenderBox || !overlayBox.hasSize) return;
    final origin = overlayBox.globalToLocal(
      _originFor(context, overlay, anchored: anchored),
    );
    final topInset =
        MediaQuery.paddingOf(overlay.context).top +
        UiSpace.s2 +
        UiRewardBurst.rise;
    HapticFeedback.lightImpact();
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => Positioned.fill(
        child: IgnorePointer(
          child: CustomSingleChildLayout(
            delegate: _BurstLayout(origin, topInset),
            child: UiRewardBurst(
              items: items,
              emphasized: emphasized,
              onDone: () {
                if (entry.mounted) entry.remove();
              },
            ),
          ),
        ),
      ),
    );
    overlay.insert(entry);
  }

  static Offset _originFor(
    BuildContext context,
    OverlayState overlay, {
    required bool anchored,
  }) {
    final route = ModalRoute.of(context);
    final box = context.findRenderObject();
    if (anchored &&
        route is! PopupRoute &&
        TickerMode.getValuesNotifier(context).value.enabled &&
        box is RenderBox &&
        box.attached &&
        box.hasSize) {
      return box.localToGlobal(box.size.center(Offset.zero));
    }
    final media = MediaQuery.of(overlay.context);
    return Offset(
      media.size.width / 2,
      media.padding.top + UiSpace.s8 + UiSpace.s4,
    );
  }

  @override
  State<UiRewardBurst> createState() => _UiRewardBurstState();
}

class _UiRewardBurstState extends State<UiRewardBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.emphasized
        ? UiRewardBurst.emphasizedDuration
        : UiRewardBurst.duration,
  );

  @override
  void initState() {
    super.initState();
    _controller.forward().then((_) => widget.onDone?.call());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final holdEnd = widget.emphasized ? 0.7 : 0.5;
    final pop = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.18, curve: Curves.easeOutBack),
    );
    final fadeIn = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.1, curve: Curves.easeOut),
    );
    final fadeOut = CurvedAnimation(
      parent: _controller,
      curve: Interval(holdEnd, 1, curve: Curves.easeIn),
    );
    final rise = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final scale = 0.6 + 0.4 * pop.value;
        final opacity = (fadeIn.value * (1 - fadeOut.value)).clamp(0.0, 1.0);
        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(0, -UiRewardBurst.rise * rise.value),
            child: Transform.scale(scale: scale, child: child),
          ),
        );
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ui.accent,
          borderRadius: UiRadius.brFull,
          boxShadow: UiShadow.md,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: UiSpace.s3,
            vertical: UiSpace.s1_5,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < widget.items.length; i++) ...[
                if (i > 0)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: UiSpace.s1_5,
                    ),
                    child: UiText(
                      '·',
                      size: UiTextSize.sm,
                      weight: UiWeight.bold,
                      color: ui.accentContrast.withValues(alpha: 0.7),
                    ),
                  ),
                FaIcon(
                  widget.items[i].icon,
                  size: UiIconSize.sm,
                  color: ui.accentContrast,
                ),
                const SizedBox(width: UiSpace.s1),
                UiText(
                  widget.items[i].label,
                  size: UiTextSize.sm,
                  weight: UiWeight.bold,
                  color: ui.accentContrast,
                  tabular: true,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _BurstLayout extends SingleChildLayoutDelegate {
  const _BurstLayout(this.origin, this.topInset);

  final Offset origin;
  final double topInset;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    return BoxConstraints.loose(
      Size(constraints.maxWidth - UiSpace.s4 * 2, constraints.maxHeight),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final maxX = size.width - UiSpace.s4 - childSize.width;
    final x = (origin.dx - childSize.width / 2).clamp(
      UiSpace.s4,
      maxX < UiSpace.s4 ? UiSpace.s4 : maxX,
    );
    final maxY = size.height - childSize.height;
    final y = (origin.dy - childSize.height / 2)
        .clamp(math.min(topInset, maxY), maxY)
        .toDouble();
    return Offset(x, y);
  }

  @override
  bool shouldRelayout(_BurstLayout oldDelegate) =>
      oldDelegate.origin != origin || oldDelegate.topInset != topInset;
}
