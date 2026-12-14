import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/core/api/page.dart';
import 'package:upfler_mobile/features/moderation/models/blocked_user.dart';
import 'package:upfler_mobile/features/moderation/models/report_reason.dart';
import 'package:upfler_mobile/features/moderation/models/report_target.dart';

class ModerationRepository {
  ModerationRepository(this._dio);

  final Dio _dio;

  String _user(String username) =>
      '${Endpoints.users}/${pathSegment(username)}';

  Future<void> report(
    ReportTarget target,
    ReportReason reason, {
    String? details,
  }) async {
    final path = switch (target) {
      PostReportTarget(:final postId) =>
        '${Endpoints.socialPosts}/${pathSegment(postId)}/report',
      CommentReportTarget(:final commentId) =>
        '${Endpoints.socialComments}/${pathSegment(commentId)}/report',
      UserReportTarget(:final username) => '${_user(username)}/report',
    };
    final trimmed = details?.trim();
    await _dio.post<void>(
      path,
      data: {
        'reason': reason.wire,
        if (trimmed != null && trimmed.isNotEmpty) 'details': trimmed,
      },
    );
  }

  Future<void> block(String username) async {
    await _dio.post<void>('${_user(username)}/block');
  }

  Future<void> unblock(String username) async {
    await _dio.delete<void>('${_user(username)}/block');
  }

  Future<Page<BlockedUser>> fetchBlocked({int page = 1, int size = 50}) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.blocksMe,
      queryParameters: {'page': page, 'size': size},
    );
    return Page.fromJson(res.data!, BlockedUser.fromJson);
  }
}

final moderationRepositoryProvider = Provider<ModerationRepository>(
  (ref) => ModerationRepository(ref.watch(dioProvider)),
);
