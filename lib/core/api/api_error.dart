import 'package:dio/dio.dart';

String apiErrorMessage(Object error, String fallback) {
  if (error is! DioException) {
    return fallback;
  }
  final data = error.response?.data;
  if (data is! Map) {
    return fallback;
  }
  final detail = data['detail'];
  if (detail is String) {
    return detail;
  }
  if (detail is List && detail.isNotEmpty) {
    final first = detail.first;
    if (first is Map && first['msg'] is String) {
      final msg = first['msg'] as String;
      final loc = first['loc'];
      final field = loc is List && loc.isNotEmpty ? loc.last : null;
      return field is String ? '$field: $msg' : msg;
    }
  }
  return fallback;
}

bool isCancelled(Object error) =>
    error is DioException && error.type == DioExceptionType.cancel;

int? statusOf(Object error) =>
    error is DioException ? error.response?.statusCode : null;
