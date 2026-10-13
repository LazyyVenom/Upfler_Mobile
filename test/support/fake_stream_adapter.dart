import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

class RecordedRequest {
  RecordedRequest(this.options, this.rawBody);

  final RequestOptions options;
  final String rawBody;

  Object? get json => rawBody.isEmpty ? null : jsonDecode(rawBody);
}

class FakeStreamAdapter implements HttpClientAdapter {
  FakeStreamAdapter({this.statusCode = 200, this.body = ''});

  final int statusCode;
  final String body;
  final List<RecordedRequest> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final raw = requestStream == null
        ? ''
        : await utf8.decodeStream(requestStream);
    requests.add(RecordedRequest(options, raw));
    return ResponseBody.fromString(
      body,
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio fakeDio(FakeStreamAdapter adapter) {
  return Dio(BaseOptions(baseUrl: 'https://api.test'))
    ..httpClientAdapter = adapter;
}
