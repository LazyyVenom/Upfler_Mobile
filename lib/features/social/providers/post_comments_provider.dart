import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/models/post_comment.dart';
import 'package:upfler_mobile/features/social/providers/post_comments_state.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';

const commentsPageSize = 20;

class PostCommentsNotifier extends Notifier<PostCommentsState> {
  PostCommentsNotifier(this.postId);

  final String postId;
  int _requestId = 0;
  Future<void>? _pending;
  final Set<String> _localIds = {};

  SocialRepository get _social => ref.read(socialRepositoryProvider);

  @override
  PostCommentsState build() {
    ref.watch(currentUsernameProvider);
    _requestId++;
    _pending = null;
    _localIds.clear();
    scheduleMicrotask(() {
      if (ref.mounted) unawaited(load());
    });
    return const PostCommentsState(loading: true);
  }

  Future<void> load() {
    final pending = _pending;
    if (pending != null) return pending;
    late final Future<void> future;
    future = _load().whenComplete(() {
      if (identical(_pending, future)) _pending = null;
    });
    return _pending = future;
  }

  Future<void> _load() async {
    final id = ++_requestId;
    _localIds.clear();
    state = state.copyWith(loading: true, error: null);
    try {
      final page = await _social.fetchComments(postId, size: commentsPageSize);
      if (!ref.mounted || id != _requestId) return;
      state = PostCommentsState(items: page.items, total: page.total, page: 1);
      _syncCount();
    } catch (error) {
      if (!ref.mounted || id != _requestId) return;
      state = state.copyWith(
        loading: false,
        error: isCancelled(error) ? null : error,
      );
    }
  }

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;
    final id = _requestId;
    final next = state.page + 1;
    state = state.copyWith(loadingMore: true);
    try {
      final page = await _social.fetchComments(
        postId,
        page: next,
        size: commentsPageSize,
      );
      if (!ref.mounted || id != _requestId) return;
      final fetchedIds = {for (final c in page.items) c.id};
      final loaded = [
        for (final c in state.items)
          if (!_localIds.contains(c.id)) c,
      ];
      final loadedIds = {for (final c in loaded) c.id};
      final local = [
        for (final c in state.items)
          if (_localIds.contains(c.id) && !fetchedIds.contains(c.id)) c,
      ];
      _localIds.removeWhere(fetchedIds.contains);
      state = state.copyWith(
        items: [
          ...loaded,
          for (final c in page.items)
            if (!loadedIds.contains(c.id)) c,
          ...local,
        ],
        total: page.total,
        page: next,
        loadingMore: false,
      );
      _syncCount();
    } catch (_) {
      if (!ref.mounted || id != _requestId) return;
      state = state.copyWith(loadingMore: false);
      rethrow;
    }
  }

  Future<void> add(String content) async {
    final user = ref.read(currentUsernameProvider);
    final created = await _social.createComment(postId, content.trim());
    ref.track(AnalyticsEvents.commentCreated, {
      AnalyticsProps.mentionCount: created.mentions.length,
    });
    if (!ref.isCurrentUser(user)) return;
    _localIds.add(created.id);
    state = state.copyWith(
      items: [...state.items, created],
      total: state.total + 1,
    );
    _syncCount();
  }

  Future<void> remove(String commentId) async {
    final index = state.items.indexWhere((c) => c.id == commentId);
    if (index == -1) return;
    final target = state.items[index];
    final user = ref.read(currentUsernameProvider);
    _drop((c) => c.id == commentId);
    try {
      await _social.deleteComment(commentId);
      _localIds.remove(commentId);
    } catch (_) {
      if (ref.isCurrentUser(user) &&
          !state.items.any((c) => c.id == commentId)) {
        final items = [...state.items]
          ..insert(index.clamp(0, state.items.length), target);
        state = state.copyWith(items: items, total: state.total + 1);
        _syncCount();
      }
      rethrow;
    }
  }

  void removeAuthor(String username) {
    final lower = username.toLowerCase();
    _drop((c) => c.author.username.toLowerCase() == lower);
  }

  void _drop(bool Function(PostComment comment) test) {
    final kept = [
      for (final c in state.items)
        if (!test(c)) c,
    ];
    final removed = state.items.length - kept.length;
    if (removed == 0) return;
    state = state.copyWith(
      items: kept,
      total: state.total > removed ? state.total - removed : 0,
    );
    _syncCount();
  }

  void _syncCount() {
    ref.read(socialFeedProvider.notifier).setCommentsCount(postId, state.total);
  }
}

final postCommentsProvider = NotifierProvider.autoDispose
    .family<PostCommentsNotifier, PostCommentsState, String>(
      PostCommentsNotifier.new,
    );
