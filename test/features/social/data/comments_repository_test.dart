import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/moderation/data/moderation_repository.dart';
import 'package:upfler_mobile/features/moderation/models/report_reason.dart';
import 'package:upfler_mobile/features/moderation/models/report_target.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';

import '../../../support/fake_responder_adapter.dart';

const _postId = '6f1c2a3e-0000-4000-8000-000000000001';
const _commentId = 'c0000000-0000-4000-8000-000000000001';

Map<String, dynamic> _commentJson({
  String id = _commentId,
  String content = 'Nice one @asha',
  List<String> mentions = const ['asha'],
  bool canDelete = true,
}) {
  return {
    'id': id,
    'post_id': _postId,
    'content': content,
    'mentions': mentions,
    'created_at': '2026-12-10T08:30:00Z',
    'author': {
      'username': 'ben',
      'name': 'Ben Ito',
      'avatar_url': null,
      'level': 3,
      'tier_name': 'Scout',
    },
    'can_delete': canDelete,
  };
}

void main() {
  group('SocialRepository comments', () {
    test('fetchComments sends paging params and parses items', () async {
      final adapter = FakeResponderAdapter.json({
        'items': [_commentJson()],
        'total': 7,
      });
      final repo = SocialRepository(buildFakeDio(adapter));

      final page = await repo.fetchComments(_postId, page: 2, size: 20);

      final req = adapter.requests.single;
      expect(req.method, 'GET');
      expect(req.uri.path, '/social/posts/$_postId/comments');
      expect(req.uri.queryParameters, {'page': '2', 'size': '20'});
      expect(page.total, 7);
      final comment = page.items.single;
      expect(comment.id, _commentId);
      expect(comment.postId, _postId);
      expect(comment.content, 'Nice one @asha');
      expect(comment.mentions, ['asha']);
      expect(comment.author.username, 'ben');
      expect(comment.author.level, 3);
      expect(comment.canDelete, isTrue);
      expect(comment.createdAt, DateTime.utc(2026, 12, 10, 8, 30));
    });

    test('fetchComments defaults mentions and can_delete', () async {
      final json = _commentJson()
        ..remove('mentions')
        ..remove('can_delete');
      final adapter = FakeResponderAdapter.json({
        'items': [json],
        'total': 1,
      });
      final repo = SocialRepository(buildFakeDio(adapter));

      final comment = (await repo.fetchComments(_postId)).items.single;

      expect(adapter.last.uri.queryParameters, {'page': '1', 'size': '50'});
      expect(comment.mentions, isEmpty);
      expect(comment.canDelete, isFalse);
    });

    test('createComment posts the content and parses the comment', () async {
      final adapter = FakeResponderAdapter.json(_commentJson(), status: 201);
      final repo = SocialRepository(buildFakeDio(adapter));

      final comment = await repo.createComment(_postId, 'Nice one @asha');

      final req = adapter.last;
      expect(req.method, 'POST');
      expect(req.uri.path, '/social/posts/$_postId/comments');
      expect(req.json, {'content': 'Nice one @asha'});
      expect(comment.id, _commentId);
    });

    test('deleteComment sends DELETE to the comment', () async {
      final adapter = FakeResponderAdapter.json(null, status: 204);
      final repo = SocialRepository(buildFakeDio(adapter));

      await repo.deleteComment(_commentId);

      expect(adapter.last.method, 'DELETE');
      expect(adapter.last.uri.path, '/social/comments/$_commentId');
    });

    test('reporting a comment posts the post report body', () async {
      final adapter = FakeResponderAdapter.json(null, status: 204);
      final repo = ModerationRepository(buildFakeDio(adapter));

      await repo.report(
        const CommentReportTarget(_commentId),
        ReportReason.harassment,
        details: '  rude  ',
      );

      expect(adapter.last.method, 'POST');
      expect(adapter.last.uri.path, '/social/comments/$_commentId/report');
      expect(adapter.last.json, {'reason': 'HARASSMENT', 'details': 'rude'});
    });
  });

  test('FeedPost parses comments_count and mentions', () {
    final post = FeedPost.fromJson({
      'id': _postId,
      'user_id': 'u-1',
      'content': 'Hi @asha',
      'publishing_type': 'PUBLIC',
      'created_at': '2026-12-10T08:30:00Z',
      'author': {'username': 'ben', 'name': 'Ben Ito'},
      'comments_count': 4,
      'mentions': ['asha'],
    });

    expect(post.commentsCount, 4);
    expect(post.mentions, ['asha']);
  });
}
