import 'dart:async';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_input.dart';
import 'ui_pressable.dart';

class UiSearchInput extends StatefulWidget {
  const UiSearchInput({
    super.key,
    this.controller,
    this.onChanged,
    this.placeholder = 'Search...',
    this.size = UiInputSize.md,
    this.debounce,
    this.enabled = true,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String placeholder;
  final UiInputSize size;
  final Duration? debounce;
  final bool enabled;
  final bool autofocus;

  @override
  State<UiSearchInput> createState() => _UiSearchInputState();
}

class _UiSearchInputState extends State<UiSearchInput> {
  late TextEditingController _controller;
  late bool _ownsController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _attach();
  }

  @override
  void didUpdateWidget(covariant UiSearchInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _detach();
      _attach();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _detach();
    super.dispose();
  }

  void _attach() {
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
  }

  void _detach() {
    _controller.removeListener(_onTextChanged);
    if (_ownsController) {
      _controller.dispose();
    }
  }

  void _onTextChanged() => setState(() {});

  void _handleChanged(String value) {
    _timer?.cancel();
    final debounce = widget.debounce;
    if (debounce == null) {
      widget.onChanged?.call(value);
      return;
    }
    _timer = Timer(debounce, () => widget.onChanged?.call(_controller.text));
  }

  void _clear() {
    _timer?.cancel();
    _controller.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final iconSize = widget.size == UiInputSize.sm
        ? UiIconSize.xs
        : UiIconSize.sm;
    return UiInput(
      controller: _controller,
      hint: widget.placeholder,
      size: widget.size,
      enabled: widget.enabled,
      autofocus: widget.autofocus,
      onChanged: _handleChanged,
      prefix: const FaIcon(FontAwesomeIcons.magnifyingGlass),
      suffix: _controller.text.isEmpty
          ? null
          : Semantics(
              button: true,
              enabled: widget.enabled,
              label: 'Clear search',
              child: UiPressable(
                key: const ValueKey('ui-search-clear'),
                onTap: widget.enabled ? _clear : null,
                builder: (context, pressed) => SizedBox.square(
                  dimension: UiSpace.s8,
                  child: Center(
                    child: FaIcon(
                      FontAwesomeIcons.xmark,
                      size: iconSize,
                      color: pressed ? ui.text : ui.textMuted,
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
