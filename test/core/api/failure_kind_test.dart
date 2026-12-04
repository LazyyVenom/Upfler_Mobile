import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/failure_kind.dart';

DioException _dio(DioExceptionType type, {int? status, Object? error}) {
  final options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    type: type,
    error: error,
    response: status == null
        ? null
        : Response(requestOptions: options, statusCode: status),
  );
}

void main() {
  test('connection errors and socket failures map to offline', () {
    expect(
      failureKindOf(_dio(DioExceptionType.connectionError)),
      FailureKind.offline,
    );
    expect(
      failureKindOf(
        _dio(
          DioExceptionType.unknown,
          error: const SocketException('Network is unreachable'),
        ),
      ),
      FailureKind.offline,
    );
    expect(failureKindOf(const SocketException('down')), FailureKind.offline);
  });

  test('timeouts and server errors map to could not load', () {
    for (final type in [
      DioExceptionType.connectionTimeout,
      DioExceptionType.sendTimeout,
      DioExceptionType.receiveTimeout,
    ]) {
      expect(failureKindOf(_dio(type)), FailureKind.couldNotLoad);
    }
    for (final status in [500, 502, 503, 400, 422]) {
      expect(
        failureKindOf(_dio(DioExceptionType.badResponse, status: status)),
        FailureKind.couldNotLoad,
      );
    }
  });

  test('status codes with their own state map to it', () {
    expect(
      failureKindOf(_dio(DioExceptionType.badResponse, status: 429)),
      FailureKind.rateLimited,
    );
    expect(
      failureKindOf(_dio(DioExceptionType.badResponse, status: 404)),
      FailureKind.notFound,
    );
    expect(
      failureKindOf(_dio(DioExceptionType.badResponse, status: 401)),
      FailureKind.sessionExpired,
    );
  });

  test('router misses are not found and anything else is broken', () {
    expect(failureKindOf(GoException('no routes')), FailureKind.notFound);
    expect(failureKindOf(StateError('bad')), FailureKind.broken);
    expect(failureKindOf(null), FailureKind.broken);
  });

  test('isOfflineError ignores non network failures', () {
    expect(isOfflineError(_dio(DioExceptionType.receiveTimeout)), isFalse);
    expect(isOfflineError(StateError('x')), isFalse);
    expect(isOfflineError(_dio(DioExceptionType.connectionError)), isTrue);
  });
}
