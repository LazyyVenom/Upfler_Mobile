import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/social/utils/mentions.dart';

List<String?> _handles(String text, List<String> mentions) => [
  for (final segment in splitMentions(text, mentions)) segment.handle,
];

TextEditingValue _at(String text, [int? caret]) => TextEditingValue(
  text: text,
  selection: TextSelection.collapsed(offset: caret ?? text.length),
);

void main() {
  group('splitMentions', () {
    test('links only handles in the resolved list', () {
      final segments = splitMentions('Hi @Ada and @ghost!', ['ada']);
      expect(segments.map((s) => s.text).join(), 'Hi @Ada and @ghost!');
      expect(segments.where((s) => s.handle != null).map((s) => s.text), [
        '@Ada',
      ]);
      expect(_handles('Hi @Ada and @ghost!', ['ada']), contains('ada'));
    });

    test('ignores emails, double @ and longer handles', () {
      expect(
        _handles('mail a@ada.com @@ada @adam', ['ada']).whereType<String>(),
        isEmpty,
      );
    });

    test('matches the longer handle when both are resolved', () {
      final linked = splitMentions('@adam, @ada.', [
        'ada',
        'adam',
      ]).where((s) => s.handle != null).map((s) => s.handle);
      expect(linked, ['adam', 'ada']);
    });

    test('skips handles inside inline and fenced code', () {
      const text = 'Run `@ada` then\n```\n@ada\n```\nthanks @ada';
      final segments = splitMentions(text, ['ada']);
      expect(segments.map((s) => s.text).join(), text);
      expect(
        [
          for (final s in segments)
            if (s.handle != null) s.text,
        ],
        ['@ada'],
      );
      expect(segments.last, (text: '@ada', handle: 'ada'));
    });

    test('returns the text unchanged without mentions', () {
      expect(splitMentions('Hi @ada', const []), [
        (text: 'Hi @ada', handle: null),
      ]);
    });
  });

  group('mention hrefs', () {
    test('round-trip a handle', () {
      expect(mentionHandleFromHref(mentionHref('ada')), 'ada');
      expect(mentionHandleFromHref('https://example.com'), isNull);
      expect(mentionHandleFromHref(null), isNull);
    });
  });

  group('activeMentionAt', () {
    test('finds the token before the caret', () {
      expect(activeMentionAt(_at('Hello @Ad')), (start: 6, query: 'ad'));
      expect(activeMentionAt(_at('@a')), (start: 0, query: 'a'));
      expect(activeMentionAt(_at('(@bo')), (start: 1, query: 'bo'));
    });

    test('ignores emails, bare @, spaces and expanded selections', () {
      expect(activeMentionAt(_at('mail a@b')), isNull);
      expect(activeMentionAt(_at('hey @')), isNull);
      expect(activeMentionAt(_at('@ada ')), isNull);
      expect(activeMentionAt(_at('@@ada')), isNull);
      expect(
        activeMentionAt(
          const TextEditingValue(
            text: '@ada',
            selection: TextSelection(baseOffset: 1, extentOffset: 3),
          ),
        ),
        isNull,
      );
    });

    test('uses only the text before the caret', () {
      expect(activeMentionAt(_at('@ad rest', 3)), (start: 0, query: 'ad'));
    });
  });

  group('insertMention', () {
    test('replaces the token with the handle and a space', () {
      final value = _at('Thanks @ad');
      final next = insertMention(value, activeMentionAt(value)!, 'ada');
      expect(next.text, 'Thanks @ada ');
      expect(next.selection, const TextSelection.collapsed(offset: 12));
    });

    test('consumes the rest of the handle after the caret', () {
      final value = _at('Hi @jo', 5).copyWith(text: 'Hi @john there');
      final next = insertMention(value, activeMentionAt(value)!, 'john');
      expect(next.text, 'Hi @john there');
      expect(next.selection.baseOffset, 9);
    });

    test('keeps text after the caret without doubling spaces', () {
      final value = _at('Hi @ad there', 6);
      final next = insertMention(value, activeMentionAt(value)!, 'ada');
      expect(next.text, 'Hi @ada there');
      expect(next.selection.baseOffset, 8);
    });
  });
}
