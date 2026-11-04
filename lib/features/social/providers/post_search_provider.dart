import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_target.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/models/reaction_type.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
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

  void retry() {
    if (state.posts.isEmpty) {
      _page = 0;
      _load();
      return;
    }
    state = PostSearchState(
      posts: state.posts,
      total: state.total,
      loading: false,
    );
    loadMore();
  }

  final Set<String> _busy = {};

  void _map(String postId, FeedPost Function(FeedPost post) update) {
    state = PostSearchState(
      posts: [for (final p in state.posts) p.id == postId ? update(p) : p],
      total: state.total,
      loading: state.loading,
      error: state.error,
    );
  }

  FeedPost? _find(String postId) {
    for (final p in state.posts) {
      if (p.id == postId) return p;
    }
    return null;
  }

  Future<void> toggleReaction(String postId, ReactionType reaction) async {
    final original = _find(postId);
    if (original == null || !_busy.add('r$postId')) return;
    final username = ref.read(currentUsernameProvider);
    _map(postId, (p) => applyReaction(p, reaction));
    try {
      final result = await ref
          .read(socialRepositoryProvider)
          .toggleReaction(postId, reaction);
      if (!ref.mounted || ref.read(currentUsernameProvider) != username) {
        return;
      }
      _map(
        postId,
        (p) => p.copyWith(
          reactions: result.reactions,
          userReactions: result.userReactions,
        ),
      );
    } catch (_) {
      if (ref.mounted) {
        _map(
          postId,
          (p) => p.copyWith(
            reactions: original.reactions,
            userReactions: original.userReactions,
          ),
        );
      }
      rethrow;
    } finally {
      _busy.remove('r$postId');
    }
  }

  Future<void> toggleBookmark(String postId) async {
    final target = _find(postId);
    if (target == null || !_busy.add('b$postId')) return;
    final next = !target.isBookmarked;
    _map(postId, (p) => p.copyWith(isBookmarked: next));
    final bookmarks = ref.read(bookmarksRepositoryProvider);
    try {
      if (next) {
        await bookmarks.addBookmark(BookmarkTarget.post, postId);
      } else {
        await bookmarks.removeBookmark(BookmarkTarget.post, postId);
      }
    } catch (_) {
      if (ref.mounted) _map(postId, (p) => p.copyWith(isBookmarked: !next));
      rethrow;
    } finally {
      _busy.remove('b$postId');
    }
  }

  Future<void> deletePost(String postId) async {
    await ref.read(socialFeedProvider.notifier).deletePost(postId);
    if (!ref.mounted) return;
    state = PostSearchState(
      posts: state.posts.where((p) => p.id != postId).toList(),
      total: state.total > 0 ? state.total - 1 : 0,
      loading: state.loading,
      error: state.error,
    );
  }

  void loadMore() {
    if (state.loading || !state.hasMore || state.error != null) return;
    _load();
  }
}

final postSearchProvider = NotifierProvider.autoDispose
    .family<PostSearchNotifier, PostSearchState, String>(
      PostSearchNotifier.new,
    );
