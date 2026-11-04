import 'dart:async';

import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_pressable.dart';
import 'ui_text.dart';

const _toastDuration = Duration(milliseconds: 2500);

class UiToastHost extends StatefulWidget {
  const UiToastHost({super.key, required this.child});

  final Widget child;

  @override
  State<UiToastHost> createState() => _UiToastHostState();
}

class _UiToastHostState extends State<UiToastHost> {
  final List<_ToastEntry> _toasts = [];
  int _nextId = 0;

  void _push({
    required String text,
    Widget? icon,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = _toastDuration,
  }) {
    setState(() {
      _toasts.add(
        _ToastEntry(
          id: _nextId++,
          text: text,
          icon: icon,
          actionLabel: actionLabel,
          onAction: onAction,
          duration: duration,
        ),
      );
    });
  }

  void _remove(int id) {
    setState(() => _toasts.removeWhere((toast) => toast.id == id));
  }

  @override
  Widget build(BuildContext context) {
    return _UiToastScope(
      state: this,
      child: Stack(
        children: [
          widget.child,
          Positioned(
            right: UiSpace.s4,
            bottom: UiSpace.s4,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: UiSpace.s2,
              children: [
                for (final toast in _toasts)
                  IgnorePointer(
                    key: ValueKey(toast.id),
                    ignoring: toast.onAction == null,
                    child: _UiToastTile(
                      text: toast.text,
                      icon: toast.icon,
                      actionLabel: toast.actionLabel,
                      onAction: toast.onAction,
                      duration: toast.duration,
                      onRemoved: () => _remove(toast.id),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class UiToast {
  const UiToast._(this._state);

  final _UiToastHostState _state;

  static UiToast of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<_UiToastScope>();
    if (scope == null) {
      throw FlutterError('UiToast.of called with no UiToastHost above it');
    }
    return UiToast._(scope.state);
  }

  void push({
    required String text,
    Widget? icon,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = _toastDuration,
  }) {
    _state._push(
      text: text,
      icon: icon,
      actionLabel: actionLabel,
      onAction: onAction,
      duration: duration,
    );
  }
}

class _UiToastScope extends InheritedWidget {
  const _UiToastScope({required this.state, required super.child});

  final _UiToastHostState state;

  @override
  bool updateShouldNotify(_UiToastScope oldWidget) => false;
}

class _ToastEntry {
  const _ToastEntry({
    required this.id,
    required this.text,
    required this.duration,
    this.icon,
    this.actionLabel,
    this.onAction,
  });

  final int id;
  final String text;
  final Widget? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Duration duration;
}

class _UiToastTile extends StatefulWidget {
  const _UiToastTile({
    required this.text,
    required this.onRemoved,
    required this.duration,
    this.icon,
    this.actionLabel,
    this.onAction,
  });

  final String text;
  final Widget? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Duration duration;
  final VoidCallback onRemoved;

  @override
  State<_UiToastTile> createState() => _UiToastTileState();
}

class _UiToastTileState extends State<_UiToastTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: UiMotion.normal,
  );
  late final Timer _timer;
  bool _actioned = false;

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener(_onStatus);
    _controller.forward();
    _timer = Timer(widget.duration, () => _controller.reverse());
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.dismissed) widget.onRemoved();
  }

  void _runAction() {
    final action = widget.onAction;
    if (action == null || _actioned) return;
    _actioned = true;
    action();
    _timer.cancel();
    _controller.reverse();
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeOut.transform(_controller.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * UiSpace.s3),
            child: child,
          ),
        );
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surfaceOverlay,
          border: Border.all(color: ui.border, width: UiBorder.width),
          borderRadius: UiRadius.brXl,
          boxShadow: UiShadow.xs2,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: UiSpace.s3,
            vertical: UiSpace.s2,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: UiSpace.s2,
            children: [
              if (widget.icon != null)
                IconTheme(
                  data: IconThemeData(color: ui.textMuted, size: UiIconSize.md),
                  child: widget.icon!,
                ),
              Flexible(
                child: UiText(
                  widget.text,
                  size: UiTextSize.xs,
                  weight: UiWeight.medium,
                  color: ui.text,
                  tabular: true,
                ),
              ),
              if (widget.actionLabel != null && widget.onAction != null)
                UiPressable(
                  onTap: _runAction,
                  builder: (context, pressed) => Padding(
                    padding: const EdgeInsets.fromLTRB(
                      UiSpace.s1,
                      UiSpace.s1,
                      0,
                      UiSpace.s1,
                    ),
                    child: UiText(
                      widget.actionLabel!,
                      size: UiTextSize.xs,
                      weight: UiWeight.semibold,
                      color: ui.accent,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
