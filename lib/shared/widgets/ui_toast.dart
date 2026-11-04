import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_pressable.dart';
import 'ui_text.dart';

const _toastDuration = Duration(milliseconds: 2500);
const _swipeDismissDistance = 32.0;
const _swipeDismissVelocity = 500.0;

enum UiToastTone { neutral, success, error }

class UiToastHost extends StatefulWidget {
  const UiToastHost({super.key, required this.child});

  final Widget child;

  @override
  State<UiToastHost> createState() => _UiToastHostState();
}

class _UiToastHostState extends State<UiToastHost> {
  _ToastEntry? _current;
  final List<_ToastEntry> _queue = [];
  int _nextId = 0;
  final Map<Object, double> _insets = {};

  void _push(_ToastEntry Function(int id) build) {
    final entry = build(_nextId++);
    final current = _current;
    if (current != null && (current.hasAction || _queue.isNotEmpty)) {
      _queue.add(entry);
      return;
    }
    setState(() => _current = entry);
    current?.onDismissed?.call();
  }

  void _dismiss(int id, {required bool actioned}) {
    final current = _current;
    if (current == null || current.id != id) return;
    setState(() => _current = _queue.isEmpty ? null : _queue.removeAt(0));
    if (!actioned) current.onDismissed?.call();
  }

  void _setInset(Object owner, double? value) {
    if (!mounted || _insets[owner] == value) return;
    setState(() {
      if (value == null) {
        _insets.remove(owner);
      } else {
        _insets[owner] = value;
      }
    });
  }

  double get _obstruction => _insets.values.fold(0.0, math.max);

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final keyboard = media.viewInsets.bottom;
    final obstruction = _obstruction;
    final double bottom;
    if (keyboard > 0) {
      bottom = keyboard + UiSpace.s2;
    } else if (obstruction > 0) {
      bottom = obstruction + media.padding.bottom + UiSpace.s2;
    } else {
      bottom = media.padding.bottom + UiSpace.s2;
    }
    final current = _current;
    return _UiToastScope(
      state: this,
      child: Stack(
        fit: StackFit.expand,
        children: [
          widget.child,
          Positioned(
            left: UiSpace.s4,
            right: UiSpace.s4,
            bottom: bottom,
            child: AnimatedSwitcher(
              duration: UiMotion.normal + UiMotion.fast,
              reverseDuration: UiMotion.normal,
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              layoutBuilder: (currentChild, previousChildren) => Stack(
                alignment: Alignment.bottomCenter,
                children: [...previousChildren, ?currentChild],
              ),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween(
                    begin: const Offset(0, 0.6),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              ),
              child: current == null
                  ? const SizedBox.shrink(key: ValueKey('ui-toast-empty'))
                  : _UiToastTile(
                      key: ValueKey(current.id),
                      entry: current,
                      onDismiss: (actioned) =>
                          _dismiss(current.id, actioned: actioned),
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
    final toast = maybeOf(context);
    if (toast == null) {
      throw FlutterError('UiToast.of called with no UiToastHost above it');
    }
    return toast;
  }

  static UiToast? maybeOf(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<_UiToastScope>();
    return scope == null ? null : UiToast._(scope.state);
  }

  void push({
    required String text,
    Widget? icon,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = _toastDuration,
    UiToastTone tone = UiToastTone.neutral,
    VoidCallback? onDismissed,
  }) {
    _state._push(
      (id) => _ToastEntry(
        id: id,
        text: text,
        icon: icon,
        actionLabel: actionLabel,
        onAction: onAction,
        duration: duration,
        tone: tone,
        onDismissed: onDismissed,
      ),
    );
  }
}

class UiToastInset extends StatefulWidget {
  const UiToastInset({super.key, required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  State<UiToastInset> createState() => _UiToastInsetState();
}

class _UiToastInsetState extends State<UiToastInset> {
  _UiToastHostState? _host;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final host = context.getInheritedWidgetOfExactType<_UiToastScope>()?.state;
    if (host != _host) {
      _schedule(_host, null);
      _host = host;
    }
    _report();
  }

  @override
  void didUpdateWidget(UiToastInset oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.height != widget.height) _report();
  }

  void _report() {
    final visible = TickerMode.valuesOf(context).enabled;
    _schedule(_host, visible ? widget.height : null);
  }

  void _schedule(_UiToastHostState? host, double? value) {
    if (host == null) return;
    SchedulerBinding.instance.addPostFrameCallback(
      (_) => host._setInset(this, value),
    );
  }

  @override
  void dispose() {
    _schedule(_host, null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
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
    required this.tone,
    this.icon,
    this.actionLabel,
    this.onAction,
    this.onDismissed,
  });

  final int id;
  final String text;
  final Widget? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Duration duration;
  final UiToastTone tone;
  final VoidCallback? onDismissed;

  bool get hasAction => actionLabel != null && onAction != null;
}

class _UiToastTile extends StatefulWidget {
  const _UiToastTile({super.key, required this.entry, required this.onDismiss});

  final _ToastEntry entry;
  final ValueChanged<bool> onDismiss;

  @override
  State<_UiToastTile> createState() => _UiToastTileState();
}

class _UiToastTileState extends State<_UiToastTile> {
  late final Timer _timer;
  double _drag = 0;
  bool _actioned = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.entry.duration, () => widget.onDismiss(false));
  }

  void _runAction() {
    final action = widget.entry.onAction;
    if (action == null || _actioned) return;
    _actioned = true;
    action();
    _timer.cancel();
    widget.onDismiss(true);
  }

  void _onDragUpdate(DragUpdateDetails details) {
    setState(() => _drag = math.max(0, _drag + details.delta.dy));
  }

  void _onDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    if (_drag > _swipeDismissDistance || velocity > _swipeDismissVelocity) {
      _timer.cancel();
      widget.onDismiss(false);
      return;
    }
    setState(() => _drag = 0);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget? _leading(UiColors ui) {
    final entry = widget.entry;
    final color = switch (entry.tone) {
      UiToastTone.neutral => ui.textMuted,
      UiToastTone.success => ui.success,
      UiToastTone.error => ui.danger,
    };
    final icon =
        entry.icon ??
        switch (entry.tone) {
          UiToastTone.neutral => null,
          UiToastTone.success => const FaIcon(FontAwesomeIcons.circleCheck),
          UiToastTone.error => const FaIcon(FontAwesomeIcons.circleExclamation),
        };
    if (icon == null) return null;
    return IconTheme(
      data: IconThemeData(color: color, size: UiIconSize.md),
      child: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final entry = widget.entry;
    final leading = _leading(ui);
    final hasAction = entry.hasAction;
    final tile = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onVerticalDragUpdate: _onDragUpdate,
      onVerticalDragEnd: _onDragEnd,
      child: AnimatedContainer(
        duration: _drag == 0 ? UiMotion.fast : Duration.zero,
        transform: Matrix4.translationValues(0, _drag, 0),
        child: Semantics(
          liveRegion: true,
          container: true,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: ui.surfaceOverlay,
              border: Border.all(color: ui.border, width: UiBorder.width),
              borderRadius: UiRadius.brXl,
              boxShadow: UiShadow.md,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: UiSpace.s12),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  UiSpace.s4,
                  UiSpace.s3,
                  hasAction ? UiSpace.s2 : UiSpace.s4,
                  UiSpace.s3,
                ),
                child: Row(
                  spacing: UiSpace.s3,
                  children: [
                    ?leading,
                    Expanded(
                      child: UiText(
                        entry.text,
                        size: UiTextSize.sm,
                        weight: UiWeight.medium,
                        color: ui.text,
                        tabular: true,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (hasAction)
                      UiPressable(
                        onTap: _runAction,
                        builder: (context, pressed) => Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: UiSpace.s2,
                            vertical: UiSpace.s1,
                          ),
                          child: UiText(
                            entry.actionLabel!,
                            size: UiTextSize.sm,
                            weight: UiWeight.semibold,
                            color: ui.accent,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return IgnorePointer(ignoring: !hasAction, child: tile);
  }
}
