import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_keyboard_done_bar.dart';
import 'ui_pressable.dart';

enum UiInputSize { sm, md }

class UiInput extends StatefulWidget {
  const UiInput({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hint,
    this.errorText,
    this.prefix,
    this.suffix,
    this.obscure = false,
    this.maxLength,
    this.minLines,
    this.maxLines = 1,
    this.size = UiInputSize.md,
    this.enabled = true,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;
  final String? errorText;
  final Widget? prefix;
  final Widget? suffix;
  final bool obscure;
  final int? maxLength;
  final int? minLines;
  final int? maxLines;
  final UiInputSize size;
  final bool enabled;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;

  @override
  State<UiInput> createState() => _UiInputState();
}

class _UiInputState extends State<UiInput> {
  FocusNode? _ownFocusNode;
  late bool _obscured = widget.obscure;

  FocusNode get _focusNode =>
      widget.focusNode ?? (_ownFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(UiInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode == widget.focusNode) return;
    (oldWidget.focusNode ?? _ownFocusNode)?.removeListener(_onFocusChanged);
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    _ownFocusNode?.dispose();
    super.dispose();
  }

  void _onFocusChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _UiInputSpec.of(widget.size);
    final hasError = widget.errorText != null;
    final borderColor = hasError
        ? ui.danger
        : _focusNode.hasFocus
        ? ui.accent
        : ui.border;
    final isMultiline = widget.maxLines != 1;

    final trailing = <Widget>[
      if (widget.suffix != null) widget.suffix!,
      if (widget.obscure)
        Semantics(
          button: true,
          enabled: widget.enabled,
          label: _obscured ? 'Show password' : 'Hide password',
          child: UiPressable(
            key: const ValueKey('ui-input-obscure-toggle'),
            onTap: widget.enabled
                ? () => setState(() => _obscured = !_obscured)
                : null,
            builder: (context, pressed) => SizedBox.square(
              dimension: UiSpace.s8,
              child: Center(
                child: FaIcon(
                  _obscured ? FontAwesomeIcons.eye : FontAwesomeIcons.eyeSlash,
                  size: spec.iconSize,
                  color: ui.textMuted,
                ),
              ),
            ),
          ),
        ),
    ];

    final numeric =
        widget.keyboardType != null &&
        (widget.keyboardType!.index == TextInputType.number.index ||
            widget.keyboardType!.index == TextInputType.phone.index);
    final showDoneBar =
        numeric && Theme.of(context).platform == TargetPlatform.iOS;

    final field = AnimatedContainer(
      duration: UiMotion.fast,
      padding: EdgeInsets.symmetric(
        horizontal: spec.inset,
        vertical: spec.paddingY,
      ),
      decoration: BoxDecoration(
        color: ui.surfaceInset,
        borderRadius: spec.radius,
        border: Border.all(color: borderColor, width: UiBorder.width),
      ),
      child: Row(
        crossAxisAlignment: isMultiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          if (widget.prefix != null) ...[
            IconTheme(
              data: IconThemeData(color: ui.textMuted, size: spec.iconSize),
              child: widget.prefix!,
            ),
            SizedBox(width: spec.gap),
          ],
          Expanded(
            child: TextSelectionTheme(
              data: TextSelectionThemeData(
                cursorColor: ui.accent,
                selectionColor: ui.accent.withValues(alpha: 0.25),
              ),
              child: TextField(
                controller: widget.controller,
                focusNode: _focusNode,
                autofocus: widget.autofocus,
                enabled: widget.enabled,
                obscureText: _obscured,
                minLines: widget.obscure ? null : widget.minLines,
                maxLines: widget.obscure ? 1 : widget.maxLines,
                maxLength: widget.maxLength,
                buildCounter: (
                  _, {
                  required currentLength,
                  required isFocused,
                  maxLength,
                }) => null,
                scrollPadding: EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  20 + (showDoneBar ? uiKeyboardDoneBarHeight : 0),
                ),
                keyboardType: widget.keyboardType,
                textInputAction: widget.textInputAction,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                style: context.text(spec.textSize, color: ui.text),
                decoration: InputDecoration(
                  isCollapsed: true,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  hintText: widget.hint,
                  hintStyle: context.text(spec.textSize, color: ui.textMuted),
                ),
              ),
            ),
          ),
          for (final widgetPart in trailing) ...[
            SizedBox(width: spec.gap),
            widgetPart,
          ],
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: context.text(
              UiTextSize.xs,
              weight: UiWeight.medium,
              color: ui.textSecondary,
            ),
          ),
          const SizedBox(height: UiSpace.s1_5),
        ],
        UiKeyboardDoneBar(
          focusNode: _focusNode,
          enabled: showDoneBar,
          child: Opacity(opacity: widget.enabled ? 1 : 0.5, child: field),
        ),
        if (hasError) ...[
          const SizedBox(height: UiSpace.s2),
          Text(
            widget.errorText!,
            style: context.text(UiTextSize.xs, color: ui.danger),
          ),
        ],
      ],
    );
  }
}

class _UiInputSpec {
  const _UiInputSpec({
    required this.inset,
    required this.paddingY,
    required this.textSize,
    required this.radius,
    required this.iconSize,
    required this.gap,
  });

  final double inset;
  final double paddingY;
  final UiTextSize textSize;
  final BorderRadius radius;
  final double iconSize;
  final double gap;

  static _UiInputSpec of(UiInputSize size) {
    return switch (size) {
      UiInputSize.sm => const _UiInputSpec(
        inset: UiSpace.s2_5,
        paddingY: UiSpace.s1_5,
        textSize: UiTextSize.xs,
        radius: UiRadius.brLg,
        iconSize: UiIconSize.sm,
        gap: UiSpace.s2_5,
      ),
      UiInputSize.md => const _UiInputSpec(
        inset: UiSpace.s3_5,
        paddingY: UiSpace.s2_5,
        textSize: UiTextSize.sm,
        radius: UiRadius.brXl,
        iconSize: UiIconSize.md,
        gap: UiSpace.s3,
      ),
    };
  }
}
