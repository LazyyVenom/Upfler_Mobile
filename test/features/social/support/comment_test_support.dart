import 'package:dio/dio.dart';

import '../../../support/fake_responder_adapter.dart';

Map<String, dynamic> commentJson({
  String id = 'comment-1',
  String postId = 'post-1',
  String username = 'ben',
  String name = 'Ben Ito',
  String content = 'Great work!',
  List<String> mentions = const [],
  bool canDelete = false,
}) {
  return {
    'id': id,
    'post_id': postId,
    'content': content,
    'mentions': mentions,
    'created_at': '2026-10-14T10:00:00Z',
    'author': {
      'username': username,
      'name': name,
      'avatar_url': null,
      'level': 2,
      'tier_name': 'Stray',
    },
    'can_delete': canDelete,
  };
}

Map<String, dynamic> commentPageJson(List<Object?> items, {int? total}) {
  return {'items': items, 'total': total ?? items.length};
}

class PagedCommentServer {
  PagedCommentServer(List<Map<String, dynamic>> comments, {this.reportedTotal})
    : comments = [...comments];

  final List<Map<String, dynamic>> comments;
  final int? reportedTotal;
  int _created = 0;

  late final FakeResponderAdapter adapter = FakeResponderAdapter(respond);

  (int, Object?) respond(RequestOptions options) {
    if (options.method == 'POST') {
      final created = commentJson(
        id: 'new-${++_created}',
        username: 'demo',
        content: (options.data as Map<String, dynamic>)['content'] as String,
        canDelete: true,
      );
      comments.add(created);
      return (201, created);
    }
    if (options.method == 'DELETE') {
      final id = options.path.split('/').last;
      comments.removeWhere((c) => c['id'] == id);
      return (204, null);
    }
    final page = options.queryParameters['page'] as int? ?? 1;
    final size = options.queryParameters['size'] as int? ?? 50;
    final start = (page - 1) * size;
    final items = start >= comments.length
        ? const <Map<String, dynamic>>[]
        : comments.sublist(start, (start + size).clamp(0, comments.length));
    return (
      200,
      commentPageJson(items, total: reportedTotal ?? comments.length),
    );
  }
}
