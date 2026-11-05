import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/analytics/user_id.dart';
import 'package:upfler_mobile/core/api/api_client_provider.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/session/user_scope.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/core/watch/watch_bridge.dart';
import 'package:upfler_mobile/features/auth/data/auth_repository.dart';
import 'package:upfler_mobile/features/auth/data/google_web_auth.dart';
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
      unawaited(_identify(me));
    } on Object catch (error) {
      if (!ref.mounted) return;
      if (isCancelled(error) || statusOf(error) == 401) {
        if (state.isSignedIn) _resetAnalytics();
        await _clearSession();
        if (!ref.mounted) return;
        state = const SessionState.signedOut();
      } else {
        state = SessionState.signedIn(state.user);
      }
    }
  }

  Future<void> _identify(UserMe me) async {
    final String? token;
    try {
      token = await _storage.readAccess();
    } on Object {
      return;
    }
    final userId = userIdFromAccessToken(token);
    if (userId == null || !ref.mounted) return;
    final username = me.username;
    ref
        .read(analyticsProvider)
        .identify(userId, properties: {AnalyticsProps.username: ?username});
  }

  void _resetAnalytics() => ref.read(analyticsProvider).reset();

  Future<void> _clearSession() async {
    await _storage.clear();
    await resetUserScopedState();
  }

  Future<void> _signIn(Token token) async {
    await _storage.save(token.accessToken, token.refreshToken);
    await _loadUser();
  }

  Future<void> _logIn(Token token, String method) async {
    await _signIn(token);
    if (ref.mounted && state.isSignedIn) {
      ref.track(AnalyticsEvents.userLoggedIn, {AnalyticsProps.method: method});
    }
  }

  Future<void> loginWithGoogle() async {
    final code = await requestGoogleCode(ref.read(authSheetProvider));
    if (code == null) {
      return;
    }
    final token = await ref
        .read(authRepositoryProvider)
        .exchangeGoogleCode(code);
    await _logIn(token, LoginMethods.google);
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
    _resetAnalytics();
    await _clearSession();
    if (!ref.mounted) return;
    state = const SessionState.signedOut();
  }

  void handleAuthFailure() {
    if (state.status == SessionStatus.signedOut) {
      return;
    }
    _resetAnalytics();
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
