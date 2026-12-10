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
    this.detailPosts = const {},
    this.detailErrors = const {},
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
  final Object? error;
  final Map<String, FeedPost> detailPosts;
  final Map<String, Object> detailErrors;
  final String? userPostsKey;
  final List<FeedPost> userPosts;
  final int userPostsTotal;
  final bool userPostsLoading;
  final Object? userPostsError;

  SocialFeedState copyWith({
    List<FeedPost>? posts,
    FeedFilter? filter,
    int? total,
    bool? loading,
    Object? error = _unset,
    Map<String, FeedPost>? detailPosts,
    Map<String, Object>? detailErrors,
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
      error: identical(error, _unset) ? this.error : error,
      detailPosts: detailPosts ?? this.detailPosts,
      detailErrors: detailErrors ?? this.detailErrors,
      userPostsKey: identical(userPostsKey, _unset)
          ? this.userPostsKey
          : userPostsKey as String?,
      userPosts: userPosts ?? this.userPosts,
      userPostsTotal: userPostsTotal ?? this.userPostsTotal,
      userPostsLoading: userPostsLoading ?? this.userPostsLoading,
      userPostsError: identical(userPostsError, _unset)
          ? this.userPostsError
          : userPostsError,
    );
  }
}
