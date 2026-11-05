import 'package:dio/dio.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/analytics/screen_name.dart';

const _reportedTypes = {
  DioExceptionType.badResponse,
  DioExceptionType.badCertificate,
  DioExceptionType.unknown,
};

class ErrorReportingInterceptor extends Interceptor {
  ErrorReportingInterceptor(this._analytics);

  final Analytics _analytics;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (shouldReport(err)) {
      final status = err.response?.statusCode;
      _analytics.reportError(
        err,
        err.stackTrace,
        context: {
          AnalyticsProps.httpMethod: err.requestOptions.method,
          AnalyticsProps.path: screenNameFor(err.requestOptions.path) ?? '/',
          AnalyticsProps.status: ?status,
        },
      );
    }
    handler.next(err);
  }
}

bool shouldReport(DioException err) {
  if (!_reportedTypes.contains(err.type)) return false;
  final status = err.response?.statusCode;
  return status == null || status >= 500;
}
