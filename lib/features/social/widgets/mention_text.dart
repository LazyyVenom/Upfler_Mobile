import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/utils/mentions.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

void openMentionedUser(BuildContext context, String handle) {
  context.push(tabPath(context, 'users/$handle'));
}

class MentionText extends StatefulWidget {
  const MentionText(
    this.text, {
    super.key,
    required this.mentions,
    this.size = UiTextSize.sm,
    this.color,
  });

  final String text;
  final List<String> mentions;
  final UiTextSize size;
  final Color? color;

  @override
  State<MentionText> createState() => _MentionTextState();
}

class _MentionTextState extends State<MentionText> {
  final List<TapGestureRecognizer> _recognizers = [];

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  void _disposeRecognizers() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    _disposeRecognizers();
    final base = context.text(
      widget.size,
      color: widget.color ?? ui.text,
      leading: UiLeading.relaxed,
    );
    final link = base.copyWith(
      color: ui.accent,
      fontWeight: UiWeight.medium.value,
    );
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          for (final segment in splitMentions(widget.text, widget.mentions))
            if (segment.handle case final handle?)
              TextSpan(
                text: segment.text,
                style: link,
                recognizer: _recognizer(handle),
              )
            else
              TextSpan(text: segment.text),
        ],
      ),
    );
  }

  TapGestureRecognizer _recognizer(String handle) {
    final recognizer = TapGestureRecognizer()
      ..onTap = () => openMentionedUser(context, handle);
    _recognizers.add(recognizer);
    return recognizer;
  }
}
