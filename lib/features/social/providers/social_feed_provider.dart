import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_target.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/models/create_post_request.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/models/reaction_helpers.dart';
import 'package:upfler_mobile/features/social/models/reaction_type.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_state.dart';

const socialFeedPageSize = 20;

class SocialFeedNotifier extends Notifier<SocialFeedState> {
  int _requestId = 0;
  final Map<String, int> _postRequestIds = {};
  int _userPostsRequestId = 0;
  int _userPostsSize = 0;
  String? _userPostsExclude;
  final Set<String> _reacting = {};
  final Set<String> _bookmarking = {};
  final Map<FeedFilter, ({List<FeedPost> posts, int total})> _filterCache = {};

  SocialRepository get _social => ref.read(socialRepositoryProvider);

  bool _stillSignedInAs(String? username) =>
      ref.mounted && ref.read(currentUsernameProvider) == username;

  @override
  SocialFeedState build() {
    ref.watch(currentUsernameProvider);
    _requestId++;
    _postRequestIds.clear();
    _userPostsRequestId++;
    _reacting.clear();
    _bookmarking.clear();
    _filterCache.clear();
    return const SocialFeedState();
  }

  Future<void> setFilter(FeedFilter filter) async {
    final leaving = state;
    if (leaving.posts.isNotEmpty && !leaving.loading) {
      _filterCache[leaving.filter] = (
        posts: leaving.posts.take(socialFeedPageSize).toList(),
        total: leaving.total,
      );
    }
    final cached = _filterCache[filter];
    state = state.copyWith(
      filter: filter,
      posts: cached?.posts ?? const [],
      total: cached?.total ?? 0,
    );
    await fetchFeed(filter: filter);
  }

  Future<void> fetchFeed({FeedFilter? filter}) async {
    final id = ++_requestId;
    final current = filter ?? state.filter;
    state = state.copyWith(loading: true, error: null);
    try {
      final page = await _social.fetchFeed(
        filter: current,
        size: socialFeedPageSize,
      );
      if (id != _requestId || state.filter != current) return;
      state = state.copyWith(
        posts: page.items,
        total: page.total,
        loading: false,
      );
    } catch (error) {
      if (id != _requestId) return;
      state = state.copyWith(
        loading: false,
        error: isCancelled(error) ? null : error,
      );
    }
  }

  Future<void> loadMore() async {
    final snapshot = state;
    if (snapshot.loading || snapshot.posts.length >= snapshot.total) return;
    final id = ++_requestId;
    state = state.copyWith(loading: true, error: null);
    try {
      final page = await _social.fetchFeed(
        filter: snapshot.filter,
        page: snapshot.posts.length ~/ socialFeedPageSize + 1,
        size: socialFeedPageSize,
      );
      if (id != _requestId || state.filter != snapshot.filter) return;
      final seen = {for (final post in state.posts) post.id};
      state = state.copyWith(
        posts: [
          ...state.posts,
          ...page.items.where((post) => !seen.contains(post.id)),
        ],
        total: page.total,
        loading: false,
      );
    } catch (error) {
      if (id != _requestId) return;
      state = state.copyWith(
        loading: false,
        error: isCancelled(error) ? null : error,
      );
    }
  }

  Future<void> fetchPost(String postId) async {
    final id = (_postRequestIds[postId] ?? 0) + 1;
    _postRequestIds[postId] = id;
    bool stale() => _postRequestIds[postId] != id;
    final cached = _findPost(postId);
    state = state.copyWith(
      detailPosts: _withEntry(state.detailPosts, postId, cached),
      detailErrors: _withEntry(state.detailErrors, postId, null),
    );
    try {
      final post = await _social.fetchPost(postId);
      if (stale()) return;
      state = state.copyWith(
        detailPosts: _withEntry(state.detailPosts, postId, post),
      );
    } catch (error) {
      if (stale()) return;
      state = state.copyWith(
        detailPosts: _withEntry(state.detailPosts, postId, null),
        detailErrors: _withEntry(
          state.detailErrors,
          postId,
          isCancelled(error) ? null : error,
        ),
      );
    }
  }

  int? fullUserPostsTotal(SocialFeedState s, String username) =>
      s.userPostsKey == username &&
          _userPostsExclude == null &&
          !s.userPostsLoading &&
          s.userPostsError == null
      ? s.userPostsTotal
      : null;

  Future<void> ensureUserPosts(
    String username, {
    required int size,
    String? excludePostId,
  }) async {
    final current = state;
    if (current.userPostsKey == username &&
        current.userPostsError == null &&
        _userPostsSize == size &&
        _userPostsExclude == excludePostId) {
      return;
    }
    await fetchUserPosts(username, size: size, excludePostId: excludePostId);
  }

  Future<void> fetchUserPosts(
    String username, {
    required int size,
    String? excludePostId,
  }) async {
    final id = ++_userPostsRequestId;
    _userPostsSize = size;
    _userPostsExclude = excludePostId;
    state = state.copyWith(
      userPosts: const [],
      userPostsKey: username,
      userPostsTotal: 0,
      userPostsLoading: true,
      userPostsError: null,
    );
    try {
      final page = await _social.fetchUserPosts(
        username,
        size: size,
        excludePostId: excludePostId,
      );
      if (id != _userPostsRequestId) return;
      state = state.copyWith(
        userPosts: page.items,
        userPostsTotal: page.total,
        userPostsLoading: false,
      );
    } catch (error) {
      if (id != _userPostsRequestId) return;
      state = state.copyWith(
        userPostsLoading: false,
        userPostsError: isCancelled(error) ? null : error,
      );
    }
  }

  Future<void> loadMoreUserPosts() async {
    final snapshot = state;
    final username = snapshot.userPostsKey;
    if (username == null ||
        snapshot.userPostsLoading ||
        snapshot.userPosts.length >= snapshot.userPostsTotal) {
      return;
    }
    final id = ++_userPostsRequestId;
    state = state.copyWith(userPostsLoading: true, userPostsError: null);
    try {
      final page = await _social.fetchUserPosts(
        username,
        page: snapshot.userPosts.length ~/ _userPostsSize + 1,
        size: _userPostsSize,
        excludePostId: _userPostsExclude,
      );
      if (id != _userPostsRequestId) return;
      final seen = {for (final post in state.userPosts) post.id};
      state = state.copyWith(
        userPosts: [
          ...state.userPosts,
          ...page.items.where((post) => !seen.contains(post.id)),
        ],
        userPostsTotal: page.total,
        userPostsLoading: false,
      );
    } catch (error) {
      if (id != _userPostsRequestId) return;
      state = state.copyWith(
        userPostsLoading: false,
        userPostsError: isCancelled(error) ? null : error,
      );
    }
  }

  Future<void> addPost(CreatePostRequest request) async {
    _filterCache.clear();
    final username = ref.read(currentUsernameProvider);
    final created = await _social.createPost(request);
    ref.track(AnalyticsEvents.postCreated, {
      AnalyticsProps.hasAttachment: request.attachments.isNotEmpty,
      AnalyticsProps.attachmentCount: request.attachments.length,
      AnalyticsProps.publishingType: request.publishingType.name,
    });
    for (final attachment in request.attachments) {
      if (attachment.newLearning != null) {
        ref.track(AnalyticsEvents.learningCreated, {
          AnalyticsProps.source: LearningSource.post.name,
        });
      }
    }
    if (!_stillSignedInAs(username)) return;
    final ownList =
        username != null &&
        state.userPostsKey == username &&
        _userPostsExclude == null;
    state = state.copyWith(
      posts: [created, ...state.posts],
      total: state.total + 1,
      userPosts: ownList ? [created, ...state.userPosts] : null,
      userPostsTotal: ownList ? state.userPostsTotal + 1 : null,
    );
    if (state.loading) unawaited(fetchFeed());
  }

  Future<void> toggleReaction(String postId, ReactionType reaction) async {
    if (_reacting.contains(postId)) return;
    final original = _findPost(postId);
    if (original == null) return;
    _reacting.add(postId);
    final username = ref.read(currentUsernameProvider);
    state = _mapPost(postId, (post) => _applyReaction(post, reaction));
    try {
      final result = await _social.toggleReaction(postId, reaction);
      if (result.isActive) {
        ref.track(AnalyticsEvents.reactionAdded, {
          AnalyticsProps.type: reaction.name,
        });
      }
      if (!_stillSignedInAs(username)) return;
      state = _mapPost(
        postId,
        (post) => post.copyWith(
          reactions: result.reactions,
          userReactions: result.userReactions,
        ),
      );
    } catch (_) {
      if (_stillSignedInAs(username)) {
        state = _mapPost(
          postId,
          (post) => post.copyWith(
            reactions: original.reactions,
            userReactions: original.userReactions,
          ),
        );
      }
      rethrow;
    } finally {
      _reacting.remove(postId);
    }
  }

  Future<void> deletePost(String postId) async {
    _filterCache.clear();
    final index = state.posts.indexWhere((post) => post.id == postId);
    final target = index == -1 ? null : state.posts[index];
    if (target != null) {
      state = state.copyWith(
        posts: state.posts.where((post) => post.id != postId).toList(),
        total: state.total > 0 ? state.total - 1 : 0,
      );
    }
    final username = ref.read(currentUsernameProvider);
    try {
      await _social.deletePost(postId);
      if (!_stillSignedInAs(username)) return;
      final listed = state.userPosts.any((post) => post.id == postId);
      state = state.copyWith(
        detailPosts: _withEntry(state.detailPosts, postId, null),
        userPosts: state.userPosts.where((post) => post.id != postId).toList(),
        userPostsTotal: listed && state.userPostsTotal > 0
            ? state.userPostsTotal - 1
            : null,
      );
      if (state.loading) unawaited(fetchFeed());
    } catch (_) {
      if (_stillSignedInAs(username) &&
          target != null &&
          !state.posts.any((post) => post.id == postId)) {
        final posts = [...state.posts];
        posts.insert(index.clamp(0, posts.length), target);
        state = state.copyWith(posts: posts, total: state.total + 1);
      }
      rethrow;
    }
  }

  Future<void> toggleBookmark(String postId) async {
    if (_bookmarking.contains(postId)) return;
    final target = _findPost(postId);
    if (target == null) return;
    _bookmarking.add(postId);
    final next = !target.isBookmarked;
    void apply(bool value) {
      state = _mapPost(postId, (post) => post.copyWith(isBookmarked: value));
    }

    apply(next);
    final username = ref.read(currentUsernameProvider);
    final bookmarks = ref.read(bookmarksRepositoryProvider);
    try {
      if (next) {
        await bookmarks.addBookmark(BookmarkTarget.post, postId);
      } else {
        await bookmarks.removeBookmark(BookmarkTarget.post, postId);
      }
    } catch (_) {
      if (_stillSignedInAs(username)) apply(!next);
      rethrow;
    } finally {
      _bookmarking.remove(postId);
    }
  }

  void setCommentsCount(String postId, int count) {
    final post = _findPost(postId);
    if (post == null || post.commentsCount == count) return;
    state = _mapPost(postId, (post) => post.copyWith(commentsCount: count));
  }

  void removeAuthor(String username) {
    _filterCache.clear();
    bool byAuthor(FeedPost post) =>
        post.author.username.toLowerCase() == username.toLowerCase();
    final removed = state.posts.where(byAuthor).length;
    final userPosts = state.userPosts.where((post) => !byAuthor(post)).toList();
    state = state.copyWith(
      posts: state.posts.where((post) => !byAuthor(post)).toList(),
      total: state.total > removed ? state.total - removed : 0,
      userPosts: userPosts,
      userPostsTotal:
          state.userPostsTotal - (state.userPosts.length - userPosts.length),
      detailPosts: {
        for (final entry in state.detailPosts.entries)
          if (!byAuthor(entry.value)) entry.key: entry.value,
      },
    );
  }

  FeedPost? _findPost(String postId) {
    final detail = state.detailPosts[postId];
    if (detail != null) return detail;
    for (final post in state.posts) {
      if (post.id == postId) return post;
    }
    for (final post in state.userPosts) {
      if (post.id == postId) return post;
    }
    return null;
  }

  SocialFeedState _mapPost(
    String postId,
    FeedPost Function(FeedPost post) update,
  ) {
    _filterCache.clear();
    FeedPost apply(FeedPost post) => post.id == postId ? update(post) : post;
    final detail = state.detailPosts[postId];
    return state.copyWith(
      posts: [for (final post in state.posts) apply(post)],
      userPosts: [for (final post in state.userPosts) apply(post)],
      detailPosts: detail == null
          ? null
          : _withEntry(state.detailPosts, postId, update(detail)),
    );
  }
}

Map<String, T> _withEntry<T extends Object>(
  Map<String, T> map,
  String key,
  T? value,
) {
  final next = {...map};
  if (value == null) {
    next.remove(key);
  } else {
    next[key] = value;
  }
  return next;
}

FeedPost _applyReaction(FeedPost post, ReactionType reaction) {
  var reactions = post.reactions;
  var userReactions = post.userReactions;
  if (userReactions.isOn(reaction)) {
    reactions = reactions.withCount(
      reaction,
      _decremented(reactions.countOf(reaction)),
    );
    userReactions = userReactions.withFlag(reaction, false);
  } else {
    for (final other in ReactionType.values) {
      if (!userReactions.isOn(other)) continue;
      reactions = reactions.withCount(
        other,
        _decremented(reactions.countOf(other)),
      );
      userReactions = userReactions.withFlag(other, false);
    }
    reactions = reactions.withCount(reaction, reactions.countOf(reaction) + 1);
    userReactions = userReactions.withFlag(reaction, true);
  }
  return post.copyWith(reactions: reactions, userReactions: userReactions);
}

int _decremented(int count) => count > 1 ? count - 1 : 0;

final socialFeedProvider =
    NotifierProvider<SocialFeedNotifier, SocialFeedState>(
      SocialFeedNotifier.new,
    );
