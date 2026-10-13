import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui_colors.dart';
import 'ui_pressable.dart';
import 'ui_text_style.dart';

enum UiInputSize { sm, md }

class UiInput extends StatefulWidget {
  const UiInput({
    super.key,
    this.controller,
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
  });

  final TextEditingController? controller;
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

  @override
  State<UiInput> createState() => _UiInputState();
}

class _UiInputState extends State<UiInput> {
  final FocusNode _focusNode = FocusNode();
  late bool _obscured = widget.obscure;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChanged)
      ..dispose();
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
        UiPressable(
          key: const ValueKey('ui-input-obscure-toggle'),
          onTap: widget.enabled
              ? () => setState(() => _obscured = !_obscured)
              : null,
          builder: (context, pressed) => FaIcon(
            _obscured ? FontAwesomeIcons.eye : FontAwesomeIcons.eyeSlash,
            size: spec.iconSize,
            color: ui.textMuted,
          ),
        ),
    ];

    final field = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: EdgeInsets.symmetric(
        horizontal: spec.inset,
        vertical: spec.paddingY,
      ),
      decoration: BoxDecoration(
        color: ui.surfaceInset,
        borderRadius: BorderRadius.circular(spec.radius),
        border: Border.all(color: borderColor),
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
                keyboardType: widget.keyboardType,
                textInputAction: widget.textInputAction,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                style: uiTextStyle(
                  context,
                  fontSize: spec.fontSize,
                  lineHeight: spec.lineHeight,
                  color: ui.text,
                ),
                decoration: InputDecoration.collapsed(
                  hintText: widget.hint,
                  hintStyle: uiTextStyle(
                    context,
                    fontSize: spec.fontSize,
                    lineHeight: spec.lineHeight,
                    color: ui.textMuted,
                  ),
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
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
        ],
        Opacity(opacity: widget.enabled ? 1 : 0.5, child: field),
        if (hasError) ...[
          const SizedBox(height: 6),
          Text(
            widget.errorText!,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.danger,
            ),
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
    required this.fontSize,
    required this.lineHeight,
    required this.radius,
    required this.iconSize,
    required this.gap,
  });

  final double inset;
  final double paddingY;
  final double fontSize;
  final double lineHeight;
  final double radius;
  final double iconSize;
  final double gap;

  static _UiInputSpec of(UiInputSize size) {
    return switch (size) {
      UiInputSize.sm => const _UiInputSpec(
        inset: 10,
        paddingY: 6,
        fontSize: 12,
        lineHeight: 16,
        radius: 8,
        iconSize: 12,
        gap: 10,
      ),
      UiInputSize.md => const _UiInputSpec(
        inset: 12,
        paddingY: 10,
        fontSize: 14,
        lineHeight: 20,
        radius: 12,
        iconSize: 14,
        gap: 12,
      ),
    };
  }
}
