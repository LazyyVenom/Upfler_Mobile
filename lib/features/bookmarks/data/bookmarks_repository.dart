import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';
import 'package:upfler_mobile/core/api/page.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_item.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_target.dart';

class BookmarksRepository {
  BookmarksRepository(this._dio);
  final Dio _dio;

  Future<Page<BookmarkItem>> fetchBookmarks({
    BookmarkTarget? type,
    int page = 1,
    int size = 50,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.bookmarks,
      queryParameters: {
        if (type != null) 'type': type.wire,
        'page': page,
        'size': size,
      },
    );
    return Page.fromJson(res.data!, BookmarkItem.fromJson);
  }

  Future<void> addBookmark(BookmarkTarget type, String targetId) async {
    await _dio.put<void>(
      '${Endpoints.bookmarks}/${type.wire}/${pathSegment(targetId)}',
    );
  }

  Future<void> removeBookmark(BookmarkTarget type, String targetId) async {
    await _dio.delete<void>(
      '${Endpoints.bookmarks}/${type.wire}/${pathSegment(targetId)}',
    );
  }
}

final bookmarksRepositoryProvider = Provider<BookmarksRepository>(
  (ref) => BookmarksRepository(ref.watch(dioProvider)),
);
