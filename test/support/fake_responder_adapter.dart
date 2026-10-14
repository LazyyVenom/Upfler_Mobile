import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

class RecordedRequest {
  RecordedRequest({
    required this.method,
    required this.path,
    required this.uri,
    required this.queryParameters,
    required this.headers,
    required this.data,
  });

  final String method;
  final String path;
  final Uri uri;
  final Map<String, dynamic> queryParameters;
  final Map<String, dynamic> headers;
  final Object? data;

  Object? get json => jsonDecode(jsonEncode(data));
}

typedef FakeResponder = FutureOr<(int, Object?)> Function(
  RequestOptions options,
);

class FakeResponderAdapter implements HttpClientAdapter {
  FakeResponderAdapter(this._respond);

  factory FakeResponderAdapter.json(Object? body, {int status = 200}) {
    return FakeResponderAdapter((_) => (status, body));
  }

  final FakeResponder _respond;
  final List<RecordedRequest> requests = [];

  RecordedRequest get last => requests.single;

  int countFor(String path) => requests.where((r) => r.path == path).length;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(
      RecordedRequest(
        method: options.method,
        path: options.path,
        uri: options.uri,
        queryParameters: Map<String, dynamic>.from(options.queryParameters),
        headers: Map<String, dynamic>.from(options.headers),
        data: options.data,
      ),
    );
    final (status, body) = await _respond(options);
    if (body == null) {
      return ResponseBody.fromString('', status);
    }
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio buildFakeDio(FakeResponderAdapter adapter) {
  return Dio(BaseOptions(baseUrl: 'https://api.test'))
    ..httpClientAdapter = adapter;
}
