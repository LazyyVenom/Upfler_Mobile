import 'package:flutter/foundation.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';

const _unset = Object();

@immutable
class SocialFeedState {
  const SocialFeedState({
    this.posts = const [],
    this.filter = FeedFilter.all,
    this.total = 0,
    this.loading = false,
    this.error,
    this.currentPost,
    this.currentPostError,
    this.userPostsKey,
    this.userPosts = const [],
    this.userPostsTotal = 0,
    this.userPostsLoading = false,
    this.userPostsError,
  });

  final List<FeedPost> posts;
  final FeedFilter filter;
  final int total;
  final bool loading;
  final String? error;
  final FeedPost? currentPost;
  final String? currentPostError;
  final String? userPostsKey;
  final List<FeedPost> userPosts;
  final int userPostsTotal;
  final bool userPostsLoading;
  final String? userPostsError;

  SocialFeedState copyWith({
    List<FeedPost>? posts,
    FeedFilter? filter,
    int? total,
    bool? loading,
    Object? error = _unset,
    Object? currentPost = _unset,
    Object? currentPostError = _unset,
    Object? userPostsKey = _unset,
    List<FeedPost>? userPosts,
    int? userPostsTotal,
    bool? userPostsLoading,
    Object? userPostsError = _unset,
  }) {
    return SocialFeedState(
      posts: posts ?? this.posts,
      filter: filter ?? this.filter,
      total: total ?? this.total,
      loading: loading ?? this.loading,
      error: identical(error, _unset) ? this.error : error as String?,
      currentPost: identical(currentPost, _unset)
          ? this.currentPost
          : currentPost as FeedPost?,
      currentPostError: identical(currentPostError, _unset)
          ? this.currentPostError
          : currentPostError as String?,
      userPostsKey: identical(userPostsKey, _unset)
          ? this.userPostsKey
          : userPostsKey as String?,
      userPosts: userPosts ?? this.userPosts,
      userPostsTotal: userPostsTotal ?? this.userPostsTotal,
      userPostsLoading: userPostsLoading ?? this.userPostsLoading,
      userPostsError: identical(userPostsError, _unset)
          ? this.userPostsError
          : userPostsError as String?,
    );
  }
}
