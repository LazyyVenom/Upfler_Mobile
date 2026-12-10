import 'package:flutter/widgets.dart';
import 'package:markdown/markdown.dart' as md;

const _mentionScheme = 'upfler-mention:';
const _handleChar = '[A-Za-z0-9_]';
const mentionQueryMaxLength = 25;

typedef MentionSegment = ({String text, String? handle});

RegExp? resolvedMentionPattern(Iterable<String> mentions) {
  final handles = {
    for (final mention in mentions)
      if (mention.trim().isNotEmpty)
        RegExp.escape(mention.trim().toLowerCase()),
  };
  if (handles.isEmpty) return null;
  return RegExp(
    '(?<![A-Za-z0-9_@])@(${handles.join('|')})(?!$_handleChar)',
    caseSensitive: false,
  );
}

final _fencedCode = RegExp(r'(```|~~~)[\s\S]*?(?:\1|$)');
final _inlineCode = RegExp(r'`[^`\n]*`');

String _maskCode(String text) {
  String blank(Match match) => ' ' * match[0]!.length;
  return text
      .replaceAllMapped(_fencedCode, blank)
      .replaceAllMapped(_inlineCode, blank);
}

List<MentionSegment> splitMentions(String text, Iterable<String> mentions) {
  final pattern = resolvedMentionPattern(mentions);
  if (pattern == null) return [(text: text, handle: null)];
  final segments = <MentionSegment>[];
  var cursor = 0;
  for (final match in pattern.allMatches(_maskCode(text))) {
    if (match.start > cursor) {
      segments.add((text: text.substring(cursor, match.start), handle: null));
    }
    segments.add((
      text: text.substring(match.start, match.end),
      handle: match[1]!.toLowerCase(),
    ));
    cursor = match.end;
  }
  if (cursor < text.length) {
    segments.add((text: text.substring(cursor), handle: null));
  }
  return segments;
}

String mentionHref(String handle) => '$_mentionScheme$handle';

String? mentionHandleFromHref(String? href) {
  if (href == null || !href.startsWith(_mentionScheme)) return null;
  final handle = href.substring(_mentionScheme.length);
  return handle.isEmpty ? null : handle;
}

List<md.InlineSyntax> mentionSyntaxes(Iterable<String> mentions) {
  final pattern = resolvedMentionPattern(mentions);
  return pattern == null ? const [] : [_MentionSyntax(pattern)];
}

class _MentionSyntax extends md.InlineSyntax {
  _MentionSyntax(RegExp pattern)
    : super(pattern.pattern, startCharacter: 0x40, caseSensitive: false);

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    final anchor = md.Element.text('a', match[0]!)
      ..attributes['href'] = mentionHref(match[1]!.toLowerCase());
    parser.addNode(anchor);
    return true;
  }
}

typedef ActiveMention = ({int start, String query});

final _activeMention = RegExp(
  '(?:^|[^A-Za-z0-9_@])@($_handleChar{1,$mentionQueryMaxLength})\$',
);

ActiveMention? activeMentionAt(TextEditingValue value) {
  final selection = value.selection;
  if (!selection.isValid || !selection.isCollapsed) return null;
  final caret = selection.baseOffset;
  if (caret > value.text.length) return null;
  final before = value.text.substring(0, caret);
  final match = _activeMention.firstMatch(before);
  if (match == null) return null;
  final query = match[1]!;
  return (start: caret - query.length - 1, query: query.toLowerCase());
}

final _handleTail = RegExp('^$_handleChar*');

TextEditingValue insertMention(
  TextEditingValue value,
  ActiveMention mention,
  String username,
) {
  final caret = value.selection.baseOffset;
  final insert = '@$username ';
  final rest = value.text.substring(caret).replaceFirst(_handleTail, '');
  final trimmedRest = rest.startsWith(' ') ? rest.substring(1) : rest;
  final text = value.text.substring(0, mention.start) + insert + trimmedRest;
  return TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: mention.start + insert.length),
  );
}
