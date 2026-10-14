import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

MarkdownStyleSheet postMarkdownStyle(BuildContext context) {
  final ui = context.ui;
  final body = uiTextStyle(
    context,
    fontSize: 14,
    lineHeight: 22,
    color: ui.text,
  );
  final heading = body.copyWith(
    fontWeight: FontWeight.w600,
    color: ui.textHeading,
  );
  return MarkdownStyleSheet(
    p: body,
    pPadding: EdgeInsets.zero,
    a: body.copyWith(color: ui.accent, fontWeight: FontWeight.w500),
    h1: heading.copyWith(fontSize: 18),
    h2: heading.copyWith(fontSize: 16),
    h3: heading.copyWith(fontSize: 15),
    listBullet: body,
    code: body.copyWith(fontSize: 12.5, fontFamily: 'monospace'),
    codeblockDecoration: BoxDecoration(
      color: ui.surfaceInset,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: ui.border),
    ),
    blockquoteDecoration: BoxDecoration(
      border: Border(left: BorderSide(color: ui.borderBold, width: 2)),
    ),
    blockquotePadding: const EdgeInsets.only(left: 10),
    blockquote: body.copyWith(
      color: ui.textSecondary,
      fontStyle: FontStyle.italic,
    ),
  );
}

Widget postCheckbox(BuildContext context, bool value) {
  return Padding(
    padding: const EdgeInsets.only(right: 6),
    child: FaIcon(
      value ? FontAwesomeIcons.squareCheck : FontAwesomeIcons.square,
      size: 12,
      color: context.ui.accent,
    ),
  );
}
