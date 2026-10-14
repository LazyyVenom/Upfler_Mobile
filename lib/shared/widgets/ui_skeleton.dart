import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_text.dart';

class UiSkeleton extends StatelessWidget {
  const UiSkeleton({
    super.key,
    this.width,
    this.height,
    this.radius = UiRadius.md,
  });

  final double? width;
  final double? height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return _UiPulse(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: context.ui.surfaceOverlay,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

class UiPageSkeleton extends StatelessWidget {
  const UiPageSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return ColoredBox(
      color: ui.base,
      child: SizedBox.expand(
        child: Center(
          child: _UiPulse(
            child: UiText('Loading…', size: UiTextSize.sm, color: ui.textFaded),
          ),
        ),
      ),
    );
  }
}

class _UiPulse extends StatefulWidget {
  const _UiPulse({required this.child});

  final Widget child;

  @override
  State<_UiPulse> createState() => _UiPulseState();
}

class _UiPulseState extends State<_UiPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  )..repeat(reverse: true);

  late final Animation<double> _opacity = Tween<double>(
    begin: 1,
    end: 0.5,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _opacity, child: widget.child);
  }
}
