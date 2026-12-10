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
