import 'package:dio/dio.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/api/auth_interceptor.dart';
import 'package:upfler_mobile/core/api/error_reporting_interceptor.dart';
import 'package:upfler_mobile/core/api/network_status.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';

class ApiClient {
  ApiClient._(this.dio, this._auth);

  final Dio dio;
  final AuthInterceptor _auth;

  void resetAuthState() => _auth.resetAuthState();
}

ApiClient createApiClient({
  required String baseUrl,
  required TokenStorage storage,
  required void Function() onAuthFailure,
  void Function(String access)? onTokensRefreshed,
  HttpClientAdapter? adapter,
  Analytics analytics = const NoopAnalytics(),
  void Function()? onOnline,
  void Function()? onOffline,
}) {
  final options = BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 20),
    contentType: Headers.jsonContentType,
  );
  final dio = Dio(options);
  final refreshDio = Dio(options);
  if (adapter != null) {
    dio.httpClientAdapter = adapter;
    refreshDio.httpClientAdapter = adapter;
  }
  final auth = AuthInterceptor(
    dio: dio,
    refreshDio: refreshDio,
    storage: storage,
    onAuthFailure: onAuthFailure,
    onTokensRefreshed: onTokensRefreshed,
  );
  dio.interceptors
    ..add(
      NetworkStatusInterceptor(
        onOnline: onOnline ?? () {},
        onOffline: onOffline ?? () {},
      ),
    )
    ..add(auth)
    ..add(ErrorReportingInterceptor(analytics));
  return ApiClient._(dio, auth);
}
