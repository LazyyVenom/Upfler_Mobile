import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';

const _toastDuration = Duration(milliseconds: 2500);
const _transitionDuration = Duration(milliseconds: 180);
const _slideOffset = 12.0;

class UiToastHost extends StatefulWidget {
  const UiToastHost({super.key, required this.child});

  final Widget child;

  @override
  State<UiToastHost> createState() => _UiToastHostState();
}

class _UiToastHostState extends State<UiToastHost> {
  final List<_ToastEntry> _toasts = [];
  int _nextId = 0;

  void _push({required String text, Widget? icon}) {
    setState(() {
      _toasts.add(_ToastEntry(id: _nextId++, text: text, icon: icon));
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
            right: 16,
            bottom: 16,
            child: IgnorePointer(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                spacing: 8,
                children: [
                  for (final toast in _toasts)
                    _UiToastTile(
                      key: ValueKey(toast.id),
                      text: toast.text,
                      icon: toast.icon,
                      onRemoved: () => _remove(toast.id),
                    ),
                ],
              ),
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

  void push({required String text, Widget? icon}) {
    _state._push(text: text, icon: icon);
  }
}

class _UiToastScope extends InheritedWidget {
  const _UiToastScope({required this.state, required super.child});

  final _UiToastHostState state;

  @override
  bool updateShouldNotify(_UiToastScope oldWidget) => false;
}

class _ToastEntry {
  const _ToastEntry({required this.id, required this.text, this.icon});

  final int id;
  final String text;
  final Widget? icon;
}

class _UiToastTile extends StatefulWidget {
  const _UiToastTile({
    super.key,
    required this.text,
    required this.onRemoved,
    this.icon,
  });

  final String text;
  final Widget? icon;
  final VoidCallback onRemoved;

  @override
  State<_UiToastTile> createState() => _UiToastTileState();
}

class _UiToastTileState extends State<_UiToastTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _transitionDuration,
  );
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener(_onStatus);
    _controller.forward();
    _timer = Timer(_toastDuration, () => _controller.reverse());
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.dismissed) widget.onRemoved();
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
            offset: Offset(0, (1 - t) * _slideOffset),
            child: child,
          ),
        );
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surfaceOverlay,
          border: Border.all(color: ui.border),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: ui.scrim.withValues(alpha: 0.08),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              if (widget.icon != null)
                IconTheme(
                  data: IconThemeData(color: ui.textMuted, size: 14),
                  child: widget.icon!,
                ),
              Flexible(
                child: Text(
                  widget.text,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: ui.text,
                    fontFeatures: const [FontFeature.tabularFigures()],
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
