import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../theme/ui.dart';

class UiSwipeTabs extends StatefulWidget {
  const UiSwipeTabs({
    super.key,
    required this.index,
    required this.count,
    required this.onChanged,
    required this.child,
    this.drag,
    this.edgeInset = 24,
  });

  final int index;
  final int count;
  final ValueChanged<int> onChanged;
  final Widget child;
  final ValueNotifier<double>? drag;
  final double edgeInset;

  @override
  State<UiSwipeTabs> createState() => _UiSwipeTabsState();
}

class _UiSwipeTabsState extends State<UiSwipeTabs>
    with SingleTickerProviderStateMixin {
  static const _commitFraction = 0.22;
  static const _commitVelocity = 450.0;
  static const _enterFraction = 0.3;
  static const _edgeResistance = 0.25;

  late final AnimationController _offset = AnimationController.unbounded(
    vsync: this,
  )..addListener(_publishDrag);

  double _width = 1;
  bool _tracking = false;
  int _gesture = 0;
  int? _awaiting;

  @override
  void didUpdateWidget(UiSwipeTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index == oldWidget.index) return;
    _awaiting = null;
    _tracking = false;
    final direction = widget.index > oldWidget.index ? 1.0 : -1.0;
    _offset.value = direction * _width * _enterFraction;
    _offset.animateTo(0, duration: UiMotion.normal, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _offset.dispose();
    super.dispose();
  }

  void _publishDrag() {
    final drag = widget.drag;
    if (drag == null || !_tracking) return;
    drag.value = (-_offset.value / _width).clamp(-1.0, 1.0);
  }

  bool _canMove(int direction) {
    final target = widget.index + direction;
    return target >= 0 && target < widget.count;
  }

  void _onStart(DragStartDetails details) {
    _width = context.size?.width ?? MediaQuery.sizeOf(context).width;
    _awaiting = null;
    _gesture++;
    _tracking = true;
    _offset.stop();
  }

  void _onUpdate(DragUpdateDetails details) {
    if (!_tracking) return;
    final delta = details.primaryDelta ?? 0;
    final next = _offset.value + delta;
    final direction = next < 0 ? 1 : -1;
    _offset.value = _canMove(direction)
        ? next.clamp(-_width, _width)
        : _offset.value + delta * _edgeResistance;
  }

  void _onEnd(DragEndDetails details) {
    if (!_tracking) return;
    final velocity = details.primaryVelocity ?? 0;
    final dx = _offset.value;
    final direction = dx < 0 ? 1 : -1;
    final flung =
        velocity.abs() > _commitVelocity && (velocity < 0) == (dx < 0);
    final far = dx.abs() > _width * _commitFraction;
    if (dx != 0 && (flung || far) && _canMove(direction)) {
      _commit(widget.index + direction, -direction * _width);
    } else {
      _settleBack();
    }
  }

  void _onCancel() {
    if (_tracking) _settleBack();
  }

  Future<void> _commit(int target, double end) async {
    await _offset.animateTo(
      end,
      duration: UiMotion.fast,
      curve: Curves.easeOut,
    );
    if (!mounted || !_tracking) return;
    _tracking = false;
    widget.drag?.value = 0;
    _awaiting = target;
    widget.onChanged(target);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _awaiting == target) {
        _awaiting = null;
        _offset.animateTo(
          0,
          duration: UiMotion.normal,
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  void _settleBack() {
    final gesture = _gesture;
    _offset
        .animateTo(0, duration: UiMotion.normal, curve: Curves.easeOutCubic)
        .whenCompleteOrCancel(() {
          if (!mounted || gesture != _gesture) return;
          _tracking = false;
          widget.drag?.value = 0;
        });
  }

  @override
  Widget build(BuildContext context) {
    _width = MediaQuery.sizeOf(context).width;
    return RawGestureDetector(
      behavior: HitTestBehavior.translucent,
      gestures: {
        _EdgeAwareDragRecognizer:
            GestureRecognizerFactoryWithHandlers<_EdgeAwareDragRecognizer>(
              () => _EdgeAwareDragRecognizer(debugOwner: this),
              (recognizer) => recognizer
                ..edgeInset = widget.edgeInset
                ..onStart = _onStart
                ..onUpdate = _onUpdate
                ..onEnd = _onEnd
                ..onCancel = _onCancel,
            ),
      },
      child: _UiSwipeScope(offset: _offset, width: _width, child: widget.child),
    );
  }
}

class UiSwipeSlide extends StatelessWidget {
  const UiSwipeSlide({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_UiSwipeScope>();
    if (scope == null) return child;
    return AnimatedBuilder(
      animation: scope.offset,
      builder: (context, child) {
        final dx = scope.offset.value;
        if (dx == 0) return child!;
        final progress = (dx.abs() / scope.width).clamp(0.0, 1.0);
        return Opacity(
          opacity: 1 - progress * 0.7,
          child: Transform.translate(offset: Offset(dx, 0), child: child),
        );
      },
      child: child,
    );
  }
}

class _UiSwipeScope extends InheritedWidget {
  const _UiSwipeScope({
    required this.offset,
    required this.width,
    required super.child,
  });

  final Animation<double> offset;
  final double width;

  @override
  bool updateShouldNotify(_UiSwipeScope oldWidget) =>
      offset != oldWidget.offset || width != oldWidget.width;
}

class _EdgeAwareDragRecognizer extends HorizontalDragGestureRecognizer {
  _EdgeAwareDragRecognizer({super.debugOwner});

  double edgeInset = 0;

  @override
  bool isPointerAllowed(PointerEvent event) {
    if (event.position.dx <= edgeInset) return false;
    return super.isPointerAllowed(event);
  }
}
