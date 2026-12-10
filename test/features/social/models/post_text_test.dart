import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/social/models/post_text.dart';

void main() {
  group('canPublishPost', () {
    test('rejects a post with only whitespace and no attachments', () {
      expect(
        canPublishPost(title: '  ', content: '\n ', attachmentCount: 0),
        isFalse,
      );
    });

    test('accepts a title, text or an attachment on its own', () {
      expect(
        canPublishPost(title: 'Week 3', content: '', attachmentCount: 0),
        isTrue,
      );
      expect(
        canPublishPost(title: '', content: 'Notes', attachmentCount: 0),
        isTrue,
      );
      expect(
        canPublishPost(title: ' ', content: ' ', attachmentCount: 1),
        isTrue,
      );
    });
  });

  group('postPreviewText', () {
    test('prefers the trimmed title', () {
      expect(postPreviewText(title: ' Week 3 ', content: 'Body'), 'Week 3');
    });

    test('falls back to plain content, then Untitled', () {
      expect(
        postPreviewText(title: ' ', content: '**Read** a book'),
        'Read a book',
      );
      expect(postPreviewText(title: null, content: ''), 'Untitled');
      expect(postPreviewText(), 'Untitled');
    });
  });
}
