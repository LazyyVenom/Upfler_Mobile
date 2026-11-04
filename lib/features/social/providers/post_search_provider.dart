import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';

const postSearchPageSize = 20;

class PostSearchState {
  const PostSearchState({
    this.posts = const [],
    this.total = 0,
    this.loading = true,
    this.error,
  });

  final List<FeedPost> posts;
  final int total;
  final bool loading;
  final String? error;

  bool get hasMore => posts.length < total;
}

class PostSearchNotifier extends Notifier<PostSearchState> {
  PostSearchNotifier(this.term);

  final String term;
  int _page = 0;

  @override
  PostSearchState build() {
    Future.microtask(_load);
    return const PostSearchState();
  }

  Future<void> _load() async {
    final next = _page + 1;
    state = PostSearchState(
      posts: state.posts,
      total: state.total,
      loading: true,
    );
    try {
      final page = await ref
          .read(socialRepositoryProvider)
          .fetchFeed(page: next, size: postSearchPageSize, q: term);
      if (!ref.mounted) return;
      _page = next;
      final seen = {for (final p in state.posts) p.id};
      state = PostSearchState(
        posts: [
          ...state.posts,
          ...page.items.where((p) => !seen.contains(p.id)),
        ],
        total: page.total,
        loading: false,
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = PostSearchState(
        posts: state.posts,
        total: state.total,
        loading: false,
        error: 'Could not search posts',
      );
    }
  }

  void retry() => _load();

  void loadMore() {
    if (state.loading || !state.hasMore || state.error != null) return;
    _load();
  }
}

final postSearchProvider = NotifierProvider.autoDispose
    .family<PostSearchNotifier, PostSearchState, String>(
      PostSearchNotifier.new,
    );
