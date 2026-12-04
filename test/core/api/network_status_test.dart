import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/network_status.dart';

import '../../support/test_app.dart';

class _SwitchableAdapter implements HttpClientAdapter {
  bool online = false;
  int status = 200;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (!online) throw const SocketException('Network is unreachable');
    return ResponseBody.fromString('{}', status);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('api traffic flips the network status both ways', () async {
    final adapter = _SwitchableAdapter();
    final container = ProviderContainer(
      overrides: await testOverrides(adapter: adapter),
    );
    addTearDown(container.dispose);
    final dio = container.read(dioProvider);

    expect(container.read(networkStatusProvider), isTrue);
    await expectLater(
      dio.get<Object>('/users/me'),
      throwsA(isA<DioException>()),
    );
    expect(container.read(networkStatusProvider), isFalse);

    adapter.online = true;
    await dio.get<Object>('/users/me');
    expect(container.read(networkStatusProvider), isTrue);
  });

  testWidgets('while offline a probe brings the status back', (tester) async {
    var reachable = false;
    var probes = 0;
    final container = ProviderContainer(
      overrides: [
        networkProbeProvider.overrideWithValue(() async {
          probes++;
          return reachable;
        }),
      ],
    );
    addTearDown(container.dispose);
    final status = container.read(networkStatusProvider.notifier);

    status.reportOffline();
    await tester.pump(networkProbeInterval);
    expect(probes, 1);
    expect(container.read(networkStatusProvider), isFalse);

    reachable = true;
    await tester.pump(networkProbeInterval);
    expect(probes, 2);
    expect(container.read(networkStatusProvider), isTrue);

    await tester.pump(networkProbeInterval * 3);
    expect(probes, 2);
  });

  test('a server error still counts as being online', () async {
    final adapter = _SwitchableAdapter();
    final container = ProviderContainer(
      overrides: await testOverrides(adapter: adapter),
    );
    addTearDown(container.dispose);
    final dio = container.read(dioProvider);

    await expectLater(dio.get<Object>('/x'), throwsA(isA<DioException>()));
    expect(container.read(networkStatusProvider), isFalse);

    adapter
      ..online = true
      ..status = 500;
    await expectLater(dio.get<Object>('/x'), throwsA(isA<DioException>()));
    expect(container.read(networkStatusProvider), isTrue);
  });
}
