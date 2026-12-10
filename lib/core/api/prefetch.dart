import 'dart:async';

import 'package:dio/dio.dart';

const _prefetchKey = 'prefetch';
const prefetchLifetime = Duration(seconds: 30);

typedef PrefetchRequest = ({String path, Map<String, Object> query});

String prefetchKeyFor(String path, Map<String, dynamic> query) {
  final normalized = path.startsWith('/') ? path : '/$path';
  final keys = query.keys.toList()..sort();
  final pairs = [for (final key in keys) '$key=${query[key]}'];
  return pairs.isEmpty ? normalized : '$normalized?${pairs.join('&')}';
}

class _Entry {
  _Entry(this.response, this.expiresAt);

  final Future<Response<dynamic>?> response;
  final DateTime expiresAt;
}

class ApiPrefetch {
  ApiPrefetch({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  final Map<String, _Entry> _entries = {};

  void prime(Dio dio, Iterable<PrefetchRequest> requests) {
    final now = _now();
    final expiresAt = now.add(prefetchLifetime);
    for (final request in requests) {
      final key = prefetchKeyFor(request.path, request.query);
      final existing = _entries[key];
      if (existing != null && !now.isAfter(existing.expiresAt)) continue;
      final response = dio
          .get<dynamic>(
            request.path,
            queryParameters: request.query,
            options: Options(extra: {_prefetchKey: true}),
          )
          .then<Response<dynamic>?>((r) => r, onError: (Object _) => null);
      _entries[key] = _Entry(response, expiresAt);
    }
  }

  Future<Response<dynamic>?>? take(RequestOptions options) {
    if (_entries.isEmpty ||
        options.method.toUpperCase() != 'GET' ||
        options.extra[_prefetchKey] == true) {
      return null;
    }
    final entry = _entries.remove(
      prefetchKeyFor(options.path, options.queryParameters),
    );
    if (entry == null || _now().isAfter(entry.expiresAt)) return null;
    return entry.response;
  }

  void clear() => _entries.clear();
}

class PrefetchInterceptor extends Interceptor {
  PrefetchInterceptor(this.prefetch);

  final ApiPrefetch prefetch;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final pending = prefetch.take(options);
    final response = pending == null ? null : await pending;
    if (response == null) {
      handler.next(options);
      return;
    }
    handler.resolve(
      Response<dynamic>(
        requestOptions: options,
        data: response.data,
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
        headers: response.headers,
      ),
    );
  }
}
