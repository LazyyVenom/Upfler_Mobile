import 'dart:async';

import 'package:dio/dio.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';

const _epochKey = 'authEpoch';
const _retriedKey = 'authRetried';

DioException _signedOut(RequestOptions options) => DioException(
  requestOptions: options,
  type: DioExceptionType.cancel,
  message: 'Signed out',
);

bool _isAuthPath(String path) {
  final normalized = path.startsWith('/') ? path : '/$path';
  return normalized.startsWith('/auth/');
}

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.dio,
    required this.refreshDio,
    required this.storage,
    required this.onAuthFailure,
    this.onTokensRefreshed,
  });

  final Dio dio;
  final Dio refreshDio;
  final TokenStorage storage;
  final void Function() onAuthFailure;
  final void Function(String access)? onTokensRefreshed;

  int _epoch = 0;
  Completer<String>? _refresh;

  void resetAuthState() {
    _epoch += 1;
    final inFlight = _refresh;
    _refresh = null;
    if (inFlight != null && !inFlight.isCompleted) {
      inFlight.completeError(
        _signedOut(RequestOptions(path: Endpoints.refresh)),
      );
    }
  }

  bool _isStale(RequestOptions options) {
    final stamped = options.extra[_epochKey];
    return stamped is int && stamped != _epoch;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.extra.putIfAbsent(_epochKey, () => _epoch);
    final access = await storage.readAccess();
    if (access != null && access.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $access';
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (_isStale(response.requestOptions)) {
      handler.reject(_signedOut(response.requestOptions));
      return;
    }
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    if (_isStale(options)) {
      handler.reject(_signedOut(options));
      return;
    }
    if (err.response?.statusCode != 401 ||
        options.extra[_retriedKey] == true ||
        _isAuthPath(options.path)) {
      handler.next(err);
      return;
    }
    options.extra[_retriedKey] = true;
    try {
      await _refreshAccess(options);
      final response = await dio.fetch<dynamic>(options);
      handler.resolve(response);
    } on DioException catch (e) {
      handler.reject(e);
    }
  }

  Future<String> _refreshAccess(RequestOptions options) {
    final inFlight = _refresh;
    if (inFlight != null) {
      return inFlight.future;
    }
    final completer = Completer<String>();
    _refresh = completer;
    _performRefresh(options).then(
      (access) {
        _clearRefresh(completer);
        if (!completer.isCompleted) {
          completer.complete(access);
        }
      },
      onError: (Object error, StackTrace stack) {
        _clearRefresh(completer);
        if (!completer.isCompleted) {
          completer.completeError(error, stack);
        }
      },
    );
    return completer.future;
  }

  void _clearRefresh(Completer<String> completer) {
    if (identical(_refresh, completer)) {
      _refresh = null;
    }
  }

  Future<String> _performRefresh(RequestOptions options) async {
    final epoch = _epoch;
    final refreshToken = await storage.readRefresh();
    if (epoch != _epoch) {
      throw _signedOut(options);
    }
    if (refreshToken == null || refreshToken.isEmpty) {
      await storage.clear();
      onAuthFailure();
      throw _signedOut(options);
    }
    try {
      final res = await refreshDio.post<Map<String, dynamic>>(
        Endpoints.refresh,
        data: {'refresh_token': refreshToken},
      );
      final body = res.data!;
      final access = body['access_token'] as String;
      final nextRefresh = body['refresh_token'] as String;
      if (epoch != _epoch) {
        throw _signedOut(options);
      }
      await storage.save(access, nextRefresh);
      onTokensRefreshed?.call(access);
      return access;
    } on DioException catch (err) {
      if (epoch != _epoch) {
        throw _signedOut(options);
      }
      final status = err.response?.statusCode;
      if (status != null && status >= 400 && status < 500 && status != 429) {
        await storage.clear();
        onAuthFailure();
        throw _signedOut(options);
      }
      rethrow;
    }
  }
}
