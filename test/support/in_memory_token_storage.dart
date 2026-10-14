import 'package:upfler_mobile/core/storage/token_storage.dart';

class InMemoryTokenStorage implements TokenStorage {
  InMemoryTokenStorage({String? access, String? refresh}) {
    _access = access;
    _refresh = refresh;
  }

  String? _access;
  String? _refresh;

  @override
  Future<String?> readAccess() async => _access;

  @override
  Future<String?> readRefresh() async => _refresh;

  @override
  Future<void> save(String access, String refresh) async {
    _access = access;
    _refresh = refresh;
  }

  @override
  Future<void> clear() async {
    _access = null;
    _refresh = null;
  }
}
