import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_client_provider.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/session/user_scope.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/core/watch/watch_bridge.dart';
import 'package:upfler_mobile/features/auth/data/auth_repository.dart';
import 'package:upfler_mobile/features/auth/models/google_mobile_request.dart';
import 'package:upfler_mobile/features/auth/models/login_request.dart';
import 'package:upfler_mobile/features/auth/models/register_request.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';

enum SessionStatus { restoring, signedOut, signedIn }

@immutable
class SessionState {
  const SessionState._(this.status, this.user);

  const SessionState.restoring() : this._(SessionStatus.restoring, null);

  const SessionState.signedOut() : this._(SessionStatus.signedOut, null);

  const SessionState.signedIn(UserMe? user)
    : this._(SessionStatus.signedIn, user);

  final SessionStatus status;
  final UserMe? user;

  bool get isSignedIn => status == SessionStatus.signedIn;

  @override
  bool operator ==(Object other) =>
      other is SessionState && other.status == status && other.user == user;

  @override
  int get hashCode => Object.hash(status, user);
}

class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() {
    Future.microtask(_restore);
    return const SessionState.restoring();
  }

  TokenStorage get _storage => ref.read(tokenStorageProvider);

  Future<void> _restore() async {
    final access = await _storage.readAccess();
    if (access == null || access.isEmpty) {
      await _clearSession();
      if (!ref.mounted) return;
      state = const SessionState.signedOut();
      return;
    }
    final refresh = await _storage.readRefresh();
    if (refresh != null && refresh.isNotEmpty) {
      await _pushToWatch(access, refresh);
    }
    await _loadUser();
  }

  Future<void> _pushToWatch(String access, String refresh) async {
    try {
      await ref
          .read(watchBridgeProvider)
          .setSession(
            access: access,
            refresh: refresh,
            baseUrl: Env.apiBaseUrl,
          );
    } on Object {
      return;
    }
  }

  Future<void> _loadUser() async {
    try {
      final me = await ref.read(profileRepositoryProvider).fetchMe();
      if (!ref.mounted) return;
      state = SessionState.signedIn(me);
    } on Object catch (error) {
      if (!ref.mounted) return;
      if (isCancelled(error) || statusOf(error) == 401) {
        await _clearSession();
        if (!ref.mounted) return;
        state = const SessionState.signedOut();
      } else {
        state = SessionState.signedIn(state.user);
      }
    }
  }

  Future<void> _clearSession() async {
    await _storage.clear();
    await resetUserScopedState();
  }

  Future<void> _signIn(Token token) async {
    await _storage.save(token.accessToken, token.refreshToken);
    await _loadUser();
  }

  Future<void> login(String identifier, String password) async {
    final token = await ref
        .read(authRepositoryProvider)
        .login(LoginRequest(identifier: identifier, password: password));
    await _signIn(token);
  }

  Future<void> register(RegisterRequest request) async {
    final token = await ref.read(authRepositoryProvider).register(request);
    await _signIn(token);
  }

  Future<void> loginWithGoogle(String idToken) async {
    final token = await ref
        .read(authRepositoryProvider)
        .loginWithGoogle(GoogleMobileRequest(idToken: idToken));
    await _signIn(token);
  }

  Future<void> applyTokens(Token token) => _signIn(token);

  Future<void> refreshUser() => _loadUser();

  void updateUser(UserMe user) {
    if (state.isSignedIn) {
      state = SessionState.signedIn(user);
    }
  }

  Future<void> logout() async {
    ref.read(apiClientProvider).resetAuthState();
    await _clearSession();
    if (!ref.mounted) return;
    state = const SessionState.signedOut();
  }

  void handleAuthFailure() {
    if (state.status == SessionStatus.signedOut) {
      return;
    }
    unawaited(resetUserScopedState());
    state = const SessionState.signedOut();
  }
}

final sessionProvider = NotifierProvider<SessionController, SessionState>(
  SessionController.new,
);

final currentUserProvider = Provider<UserMe?>(
  (ref) => ref.watch(sessionProvider.select((s) => s.user)),
);

final currentUsernameProvider = Provider<String?>(
  (ref) => ref.watch(
    sessionProvider.select((s) => s.isSignedIn ? s.user?.username : null),
  ),
);

extension CurrentUserGuard on Ref {
  bool isCurrentUser(String? username) =>
      mounted && read(currentUsernameProvider) == username;
}

final profileTimeZoneProvider = Provider<String>(
  (ref) => ref.watch(sessionProvider.select((s) => s.user?.timezone ?? 'UTC')),
);
