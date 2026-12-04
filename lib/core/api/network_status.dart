import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/failure_kind.dart';
import 'package:upfler_mobile/core/config/env.dart';

typedef NetworkProbe = Future<bool> Function();

const networkProbeInterval = Duration(seconds: 4);

Future<bool> lookupHost(String host) async {
  try {
    final found = await InternetAddress.lookup(host)
        .timeout(const Duration(seconds: 3));
    return found.isNotEmpty && found.first.rawAddress.isNotEmpty;
  } on Object {
    return false;
  }
}

final networkProbeProvider = Provider<NetworkProbe>(
  (ref) =>
      () => lookupHost(Uri.parse(Env.apiBaseUrl).host),
);

class NetworkStatusController extends Notifier<bool> {
  Timer? _timer;
  bool _probing = false;

  @override
  bool build() {
    ref.onDispose(_stop);
    return true;
  }

  bool get online => state;

  void reportOffline() {
    if (!state) return;
    state = false;
    _timer = Timer.periodic(networkProbeInterval, (_) => _probe());
  }

  void reportOnline() {
    _stop();
    if (!state) state = true;
  }

  Future<void> _probe() async {
    if (_probing) return;
    _probing = true;
    try {
      final reachable = await ref.read(networkProbeProvider)();
      if (reachable && ref.mounted) reportOnline();
    } finally {
      _probing = false;
    }
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }
}

final networkStatusProvider = NotifierProvider<NetworkStatusController, bool>(
  NetworkStatusController.new,
);

class NetworkStatusInterceptor extends Interceptor {
  NetworkStatusInterceptor({required this.onOnline, required this.onOffline});

  final void Function() onOnline;
  final void Function() onOffline;

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    onOnline();
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (isOfflineError(err)) {
      onOffline();
    } else if (err.response != null) {
      onOnline();
    }
    handler.next(err);
  }
}
