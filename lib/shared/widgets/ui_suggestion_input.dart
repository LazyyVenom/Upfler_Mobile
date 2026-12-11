import 'package:flutter/material.dart';

import '../theme/ui.dart';
import 'ui_chip.dart';
import 'ui_input.dart';

List<String> filterSuggestions(
  List<String> suggestions,
  String value, {
  int limit = 8,
}) {
  final term = value.trim().toLowerCase();
  final seen = <String>{};
  final starts = <String>[];
  final contains = <String>[];
  for (final item in suggestions) {
    final key = item.toLowerCase();
    if (key == term || !seen.add(key)) continue;
    if (term.isEmpty || key.startsWith(term)) {
      starts.add(item);
    } else if (key.contains(term)) {
      contains.add(item);
    }
  }
  return [...starts, ...contains].take(limit).toList();
}

class UiSuggestionInput extends StatefulWidget {
  const UiSuggestionInput({
    super.key,
    required this.controller,
    required this.suggestions,
    this.label,
    this.hint,
    this.maxLength,
    this.onChanged,
  });

  final TextEditingController controller;
  final List<String> suggestions;
  final String? label;
  final String? hint;
  final int? maxLength;
  final ValueChanged<String>? onChanged;

  @override
  State<UiSuggestionInput> createState() => _UiSuggestionInputState();
}

class _UiSuggestionInputState extends State<UiSuggestionInput> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onText);
  }

  @override
  void didUpdateWidget(UiSuggestionInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller == widget.controller) return;
    oldWidget.controller.removeListener(_onText);
    widget.controller.addListener(_onText);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onText);
    super.dispose();
  }

  void _onText() => setState(() {});

  void _pick(String value) {
    widget.controller.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
    widget.onChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final matches = filterSuggestions(
      widget.suggestions,
      widget.controller.text,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        UiInput(
          controller: widget.controller,
          label: widget.label,
          hint: widget.hint,
          maxLength: widget.maxLength,
          textInputAction: TextInputAction.next,
          onChanged: widget.onChanged,
        ),
        if (matches.isNotEmpty) ...[
          const SizedBox(height: UiSpace.s1),
          Semantics(
            container: true,
            label: 'Suggestions',
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: UiSpace.s2,
                children: [
                  for (final item in matches)
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 44),
                      child: Center(
                        child: UiChip(
                          key: ValueKey('suggestion-$item'),
                          label: item,
                          onTap: () => _pick(item),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
