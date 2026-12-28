import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:upfler_mobile/features/social/utils/mentions.dart';
import 'package:upfler_mobile/features/social/widgets/mention_text.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';

const _markerSlot = UiSpace.s5;
const _markerGap = UiSpace.s1_5;
const _checkboxBox = UiSpace.s4;
const _dot = UiSpace.s1_5;

class PostMarkdownBody extends StatelessWidget {
  const PostMarkdownBody({
    super.key,
    required this.data,
    this.mentions = const [],
  });

  final String data;
  final List<String> mentions;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final body = context.text(
      UiTextSize.sm,
      color: ui.text,
      leading: UiLeading.relaxed,
    );
    final lineHeight =
        MediaQuery.textScalerOf(context).scale(body.fontSize!) * body.height!;
    return MarkdownBody(
      data: data,
      shrinkWrap: true,
      softLineBreak: true,
      inlineSyntaxes: mentionSyntaxes(mentions),
      onTapLink: (text, href, title) {
        final handle = mentionHandleFromHref(href);
        if (handle != null) openMentionedUser(context, handle);
      },
      styleSheet: _styleSheet(context, body),
      imageBuilder: (uri, title, alt) => alt == null || alt.trim().isEmpty
          ? const SizedBox.shrink()
          : Text(alt, style: body.copyWith(color: ui.textSecondary)),
      bulletBuilder: (params) => _ListMarker(
        params: params,
        lineHeight: lineHeight,
        numberStyle: body.copyWith(
          color: ui.textSecondary,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
      checkboxBuilder: (checked) =>
          _TaskMarker(checked: checked, lineHeight: lineHeight),
    );
  }

  MarkdownStyleSheet _styleSheet(BuildContext context, TextStyle body) {
    final ui = context.ui;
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
      listIndent: _markerSlot,
      listBulletPadding: const EdgeInsets.only(right: _markerGap),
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
}

class _ListMarker extends StatelessWidget {
  const _ListMarker({
    required this.params,
    required this.lineHeight,
    required this.numberStyle,
  });

  final MarkdownBulletParameters params;
  final double lineHeight;
  final TextStyle numberStyle;

  @override
  Widget build(BuildContext context) {
    if (params.style == BulletStyle.orderedList) {
      return Text(
        '${params.index + 1}.',
        textAlign: TextAlign.right,
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.visible,
        style: numberStyle,
      );
    }
    final ui = context.ui;
    final level = params.nestLevel % 3;
    return SizedBox(
      height: lineHeight,
      child: Center(
        child: Container(
          key: const ValueKey('post-markdown-bullet'),
          width: _dot,
          height: _dot,
          decoration: BoxDecoration(
            color: level == 1 ? null : ui.textSecondary,
            shape: level == 2 ? BoxShape.rectangle : BoxShape.circle,
            border: level == 1
                ? Border.all(color: ui.textSecondary, width: UiBorder.width)
                : null,
          ),
        ),
      ),
    );
  }
}

class _TaskMarker extends StatelessWidget {
  const _TaskMarker({required this.checked, required this.lineHeight});

  final bool checked;
  final double lineHeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _markerSlot + _markerGap,
      height: lineHeight,
      child: Align(
        alignment: Alignment.centerLeft,
        child: SizedBox.square(
          dimension: _checkboxBox,
          child: OverflowBox(
            maxWidth: double.infinity,
            maxHeight: double.infinity,
            child: UiCheckbox(value: checked, readOnly: true),
          ),
        ),
      ),
    );
  }
}
