import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

enum FocusControlsSize { md, lg }

class FocusEndAction {
  const FocusEndAction({required this.prompt, required this.onConfirm});

  final String prompt;
  final VoidCallback onConfirm;
}

class FocusSessionControls extends StatefulWidget {
  const FocusSessionControls({
    required this.isRunning,
    required this.startLabel,
    required this.onStart,
    required this.onPause,
    this.startVariant = UiButtonVariant.accent,
    this.end,
    this.size = FocusControlsSize.md,
    this.children = const [],
    super.key,
  });

  final bool isRunning;
  final String startLabel;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final UiButtonVariant startVariant;
  final FocusEndAction? end;
  final FocusControlsSize size;
  final List<Widget> children;

  @override
  State<FocusSessionControls> createState() => _FocusSessionControlsState();
}

class _FocusSessionControlsState extends State<FocusSessionControls> {
  bool _confirming = false;

  bool get _canEnd => widget.end != null && !widget.isRunning;

  UiButtonSize get _buttonSize =>
      widget.size == FocusControlsSize.lg ? UiButtonSize.lg : UiButtonSize.md;

  @override
  Widget build(BuildContext context) {
    final end = widget.end;
    if (_confirming && _canEnd && end != null) {
      return _confirm(context, end);
    }
    final large = widget.size == FocusControlsSize.lg;
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: UiSpace.s3,
      runSpacing: UiSpace.s3,
      children: [
        UiButton(
          label: widget.isRunning ? 'Pause' : widget.startLabel,
          variant: widget.isRunning
              ? UiButtonVariant.outline
              : widget.startVariant,
          shape: UiButtonShape.pill,
          size: _buttonSize,
          minWidth: large ? 170 : 140,
          leftIcon: FaIcon(
            widget.isRunning ? FontAwesomeIcons.pause : FontAwesomeIcons.play,
            size: UiIconSize.md,
          ),
          onPressed: widget.isRunning ? widget.onPause : widget.onStart,
        ),
        if (_canEnd)
          UiButton(
            label: 'End',
            variant: UiButtonVariant.outline,
            shape: UiButtonShape.pill,
            size: _buttonSize,
            leftIcon: const FaIcon(FontAwesomeIcons.stop, size: UiIconSize.md),
            onPressed: () => setState(() => _confirming = true),
          ),
        ...widget.children,
      ],
    );
  }

  Widget _confirm(BuildContext context, FocusEndAction end) {
    final ui = context.ui;
    return Semantics(
      container: true,
      label: 'End session',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: UiSpace.s3,
        children: [
          UiText(
            end.prompt,
            size: UiTextSize.sm,
            color: ui.textMuted,
            align: TextAlign.center,
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: UiSpace.s2_5,
            runSpacing: UiSpace.s2_5,
            children: [
              UiButton(
                label: 'Cancel',
                variant: UiButtonVariant.outline,
                shape: UiButtonShape.pill,
                size: _buttonSize,
                onPressed: () => setState(() => _confirming = false),
              ),
              UiButton(
                label: 'End session',
                variant: UiButtonVariant.danger,
                shape: UiButtonShape.pill,
                size: _buttonSize,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.stop,
                  size: UiIconSize.md,
                ),
                onPressed: () {
                  setState(() => _confirming = false);
                  end.onConfirm();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
