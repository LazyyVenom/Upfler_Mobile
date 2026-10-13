import 'package:dio/dio.dart';
import 'package:upfler_mobile/core/api/auth_interceptor.dart';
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
  dio.interceptors.add(auth);
  return ApiClient._(dio, auth);
}

Dio createApiDio({
  required String baseUrl,
  required TokenStorage storage,
  required void Function() onAuthFailure,
  void Function(String access)? onTokensRefreshed,
  HttpClientAdapter? adapter,
}) => createApiClient(
  baseUrl: baseUrl,
  storage: storage,
  onAuthFailure: onAuthFailure,
  onTokensRefreshed: onTokensRefreshed,
  adapter: adapter,
).dio;
