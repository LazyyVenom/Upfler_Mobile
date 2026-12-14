import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/core/api/page.dart';
import 'package:upfler_mobile/features/notifications/models/notification_category.dart';
import 'package:upfler_mobile/features/notifications/models/notification_response.dart';

class NotificationsRepository {
  NotificationsRepository(this._dio);
  final Dio _dio;

  Future<Page<NotificationResponse>> fetchNotifications({
    NotificationCategory? category,
    bool unreadOnly = false,
    int page = 1,
    int size = 20,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.notifications,
      queryParameters: {
        if (category != null) 'category': category.name.toUpperCase(),
        if (unreadOnly) 'unread_only': true,
        'page': page,
        'size': size,
      },
    );
    return Page.fromJson(res.data!, NotificationResponse.fromJson);
  }

  Future<int> fetchUnreadCount() async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.notificationsUnreadCount,
    );
    return res.data!['count'] as int;
  }

  Future<void> markAllRead() async {
    await _dio.post<void>(Endpoints.notificationsReadAll);
  }

  Future<void> setRead(String id, {required bool read}) async {
    await _dio.patch<void>(
      '${Endpoints.notifications}/${pathSegment(id)}',
      data: {'read': read},
    );
  }

  Future<void> deleteNotification(String id) async {
    await _dio.delete<void>('${Endpoints.notifications}/${pathSegment(id)}');
  }
}

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => NotificationsRepository(ref.watch(dioProvider)),
);
