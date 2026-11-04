import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/features/social/models/create_post_request.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/models/feed_page.dart';
import 'package:upfler_mobile/features/social/models/feed_post.dart';
import 'package:upfler_mobile/features/social/models/reaction_toggle_request.dart';
import 'package:upfler_mobile/features/social/models/reaction_toggle_response.dart';
import 'package:upfler_mobile/features/social/models/reaction_type.dart';

class SocialRepository {
  SocialRepository(this._dio);
  final Dio _dio;

  Future<FeedPage> fetchFeed({
    FeedFilter filter = FeedFilter.all,
    int page = 1,
    int size = 20,
    String? q,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.socialFeed,
      queryParameters: {
        'filter': filter.wire,
        'page': page,
        'size': size,
        'q': ?q,
      },
    );
    return FeedPage.fromJson(res.data!);
  }

  Future<FeedPage> fetchUserPosts(
    String username, {
    int page = 1,
    int size = 20,
    String? excludePostId,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.socialUsers}/${Uri.encodeComponent(username)}/posts',
      queryParameters: {
        'page': page,
        'size': size,
        'exclude_post_id': ?excludePostId,
      },
    );
    return FeedPage.fromJson(res.data!);
  }

  Future<FeedPost> fetchPost(String postId) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.socialPosts}/$postId',
    );
    return FeedPost.fromJson(res.data!);
  }

  Future<FeedPost> createPost(CreatePostRequest request) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.socialPosts,
      data: request.toJson(),
    );
    return FeedPost.fromJson(res.data!);
  }

  Future<void> deletePost(String postId) async {
    await _dio.delete<void>('${Endpoints.socialPosts}/$postId');
  }

  Future<ReactionToggleResponse> toggleReaction(
    String postId,
    ReactionType reaction,
  ) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '${Endpoints.socialPosts}/$postId/react',
      data: ReactionToggleRequest(reactionType: reaction).toJson(),
    );
    return ReactionToggleResponse.fromJson(res.data!);
  }
}

final socialRepositoryProvider = Provider<SocialRepository>(
  (ref) => SocialRepository(ref.watch(dioProvider)),
);
