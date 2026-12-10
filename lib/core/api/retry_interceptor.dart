import 'dart:io';

import 'package:dio/dio.dart';

const _retriedKey = 'transientRetried';

bool isTransientConnectionError(DioException err) {
  return switch (err.type) {
    DioExceptionType.connectionError ||
    DioExceptionType.connectionTimeout => true,
    DioExceptionType.unknown =>
      err.error is SocketException || err.error is HttpException,
    _ => false,
  };
}

class RetryInterceptor extends Interceptor {
  RetryInterceptor(this.dio);

  final Dio dio;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    if (options.method.toUpperCase() != 'GET' ||
        options.extra[_retriedKey] == true ||
        !isTransientConnectionError(err)) {
      handler.next(err);
      return;
    }
    options.extra[_retriedKey] = true;
    try {
      handler.resolve(await dio.fetch<dynamic>(options));
    } on DioException catch (retryError) {
      handler.reject(retryError);
    }
  }
}
