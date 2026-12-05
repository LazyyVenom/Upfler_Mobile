import 'dart:io';

import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';

enum FailureKind {
  notFound,
  broken,
  offline,
  couldNotLoad,
  rateLimited,
  sessionExpired,
}

const crashFailure = 'crash';

extension FailureKindName on FailureKind {
  String get analyticsName => switch (this) {
    FailureKind.notFound => 'not_found',
    FailureKind.broken => 'broken',
    FailureKind.offline => 'offline',
    FailureKind.couldNotLoad => 'could_not_load',
    FailureKind.rateLimited => 'rate_limited',
    FailureKind.sessionExpired => 'session_expired',
  };
}

const _offlineTypes = {DioExceptionType.connectionError};

const _timeoutTypes = {
  DioExceptionType.connectionTimeout,
  DioExceptionType.sendTimeout,
  DioExceptionType.receiveTimeout,
};

bool isOfflineError(Object? error) {
  if (error is SocketException) return true;
  if (error is! DioException) return false;
  if (_offlineTypes.contains(error.type)) return true;
  return error.type == DioExceptionType.unknown &&
      error.error is SocketException;
}

FailureKind failureKindOf(Object? error) {
  if (error is GoException) return FailureKind.notFound;
  if (isOfflineError(error)) return FailureKind.offline;
  if (error is! DioException) return FailureKind.broken;
  if (_timeoutTypes.contains(error.type)) return FailureKind.couldNotLoad;
  return switch (error.response?.statusCode) {
    401 => FailureKind.sessionExpired,
    404 => FailureKind.notFound,
    429 => FailureKind.rateLimited,
    _ => FailureKind.couldNotLoad,
  };
}
