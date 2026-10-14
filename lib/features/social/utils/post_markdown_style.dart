import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

MarkdownStyleSheet postMarkdownStyle(BuildContext context) {
  final ui = context.ui;
  final body = context.text(
    UiTextSize.sm,
    color: ui.text,
    leading: UiLeading.relaxed,
  );
  final heading = body.copyWith(
    fontWeight: UiWeight.semibold.value,
    color: ui.textHeading,
  );
  return MarkdownStyleSheet(
    p: body,
    pPadding: EdgeInsets.zero,
    a: body.copyWith(color: ui.accent, fontWeight: UiWeight.medium.value),
    h1: heading.copyWith(fontSize: UiTextSize.lg.fontSize),
    h2: heading.copyWith(fontSize: UiTextSize.base.fontSize),
    h3: heading.copyWith(fontSize: UiTextSize.sm.fontSize),
    listBullet: body,
    code: body.copyWith(
      fontSize: UiTextSize.xs.fontSize,
      fontFamily: 'monospace',
    ),
    codeblockDecoration: BoxDecoration(
      color: ui.surfaceInset,
      borderRadius: UiRadius.brXl,
      border: Border.all(color: ui.border),
    ),
    blockquoteDecoration: BoxDecoration(
      border: Border(
        left: BorderSide(color: ui.borderBold, width: UiBorder.thick),
      ),
    ),
    blockquotePadding: const EdgeInsets.only(left: UiSpace.s2_5),
    blockquote: body.copyWith(
      color: ui.textSecondary,
      fontStyle: FontStyle.italic,
    ),
  );
}

Widget postCheckbox(BuildContext context, bool value) {
  return Padding(
    padding: const EdgeInsets.only(right: UiSpace.s1_5),
    child: FaIcon(
      value ? FontAwesomeIcons.squareCheck : FontAwesomeIcons.square,
      size: UiIconSize.sm,
      color: context.ui.accent,
    ),
  );
}
