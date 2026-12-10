import 'package:flutter/foundation.dart';
import 'package:upfler_mobile/features/social/models/post_comment.dart';

const _unset = Object();

@immutable
class PostCommentsState {
  const PostCommentsState({
    this.items = const [],
    this.total = 0,
    this.page = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
  });

  final List<PostComment> items;
  final int total;
  final int page;
  final bool loading;
  final bool loadingMore;
  final Object? error;

  bool get hasMore => page > 0 && items.length < total;

  PostCommentsState copyWith({
    List<PostComment>? items,
    int? total,
    int? page,
    bool? loading,
    bool? loadingMore,
    Object? error = _unset,
  }) {
    return PostCommentsState(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      loading: loading ?? this.loading,
      loadingMore: loadingMore ?? this.loadingMore,
      error: identical(error, _unset) ? this.error : error,
    );
  }
}
