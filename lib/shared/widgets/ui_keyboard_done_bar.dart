import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_pressable.dart';
import 'ui_text.dart';

const double uiKeyboardDoneBarHeight = 40;

double uiKeyboardAccessoryInset(BuildContext context) {
  final keyboardUp = MediaQuery.viewInsetsOf(context).bottom > 0;
  return keyboardUp && Theme.of(context).platform == TargetPlatform.iOS
      ? uiKeyboardDoneBarHeight
      : 0;
}

class UiKeyboardDoneBar extends StatefulWidget {
  const UiKeyboardDoneBar({
    super.key,
    required this.focusNode,
    required this.child,
    this.enabled = true,
  });

  final FocusNode focusNode;
  final Widget child;
  final bool enabled;

  @override
  State<UiKeyboardDoneBar> createState() => _UiKeyboardDoneBarState();
}

class _UiKeyboardDoneBarState extends State<UiKeyboardDoneBar> {
  OverlayEntry? _entry;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_sync);
  }

  @override
  void didUpdateWidget(UiKeyboardDoneBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      oldWidget.focusNode.removeListener(_sync);
      widget.focusNode.addListener(_sync);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _sync();
      }
    });
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_sync);
    _remove();
    super.dispose();
  }

  void _remove() {
    _entry?.remove();
    _entry?.dispose();
    _entry = null;
  }

  void _sync() {
    final show = widget.enabled && widget.focusNode.hasFocus;
    if (show && _entry == null) {
      final entry = OverlayEntry(
        builder: (overlayContext) =>
            _DoneBar(onDone: () => widget.focusNode.unfocus()),
      );
      _entry = entry;
      Overlay.of(context, rootOverlay: true).insert(entry);
    } else if (!show && _entry != null) {
      _remove();
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _DoneBar extends StatelessWidget {
  const _DoneBar({required this.onDone});

  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    if (keyboard <= 0) {
      return const SizedBox.shrink();
    }
    return Positioned(
      left: 0,
      right: 0,
      bottom: keyboard,
      child: Material(
        color: ui.surface,
        child: SizedBox(
          height: uiKeyboardDoneBarHeight,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: ui.border)),
            ),
            child: Align(
              alignment: Alignment.centerRight,
              child: UiPressable(
                onTap: onDone,
                builder: (context, pressed) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
                  child: Center(
                    widthFactor: 1,
                    child: UiText(
                      'Done',
                      size: UiTextSize.sm,
                      weight: UiWeight.semibold,
                      color: pressed ? ui.textHeading : ui.accent,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
