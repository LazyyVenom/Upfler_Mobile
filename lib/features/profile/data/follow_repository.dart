import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/core/api/page.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_item.dart';

class FollowRepository {
  FollowRepository(this._dio);

  final Dio _dio;

  Future<void> follow(String username) async {
    await _dio.put<void>(
      '${Endpoints.followUnfollow}/${pathSegment(username)}',
    );
  }

  Future<void> unfollow(String username) async {
    await _dio.delete<void>(
      '${Endpoints.followUnfollow}/${pathSegment(username)}',
    );
  }

  Future<Page<FollowListItem>> fetchFollowers(
    String username, {
    int page = 1,
    int size = 20,
  }) => _fetchList(username, 'followers', page, size);

  Future<Page<FollowListItem>> fetchFollowing(
    String username, {
    int page = 1,
    int size = 20,
  }) => _fetchList(username, 'following', page, size);

  Future<Page<FollowListItem>> _fetchList(
    String username,
    String mode,
    int page,
    int size,
  ) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.users}/${pathSegment(username)}/${pathSegment(mode)}',
      queryParameters: {'page': page, 'size': size},
    );
    return Page.fromJson(res.data!, FollowListItem.fromJson);
  }
}

final followRepositoryProvider = Provider<FollowRepository>(
  (ref) => FollowRepository(ref.watch(dioProvider)),
);
