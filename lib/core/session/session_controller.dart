import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/analytics/user_id.dart';
import 'package:upfler_mobile/core/api/api_client_provider.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_user_cache.dart';
import 'package:upfler_mobile/core/session/user_scope.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/core/watch/watch_link.dart';
import 'package:upfler_mobile/features/auth/data/apple_auth.dart';
import 'package:upfler_mobile/features/auth/data/auth_repository.dart';
import 'package:upfler_mobile/features/auth/data/google_web_auth.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';
import 'package:upfler_mobile/features/feed/home_prefetch.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';

enum SessionStatus { restoring, signedOut, signedIn }

@immutable
class SessionState {
  const SessionState._(this.status, this.user, {this.expired = false});

  const SessionState.restoring() : this._(SessionStatus.restoring, null);

  const SessionState.signedOut() : this._(SessionStatus.signedOut, null);

  const SessionState.expired()
    : this._(SessionStatus.signedOut, null, expired: true);

  const SessionState.signedIn(UserMe? user)
    : this._(SessionStatus.signedIn, user);

  final SessionStatus status;
  final UserMe? user;
  final bool expired;

  bool get isSignedIn => status == SessionStatus.signedIn;

  @override
  bool operator ==(Object other) =>
      other is SessionState &&
      other.status == status &&
      other.user == user &&
      other.expired == expired;

  @override
  int get hashCode => Object.hash(status, user, expired);
}

class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() {
    Future.microtask(_restore);
    return const SessionState.restoring();
  }

  TokenStorage get _storage => ref.read(tokenStorageProvider);

  Future<void> _restore() async {
    final access = await _readAccess();
    if (!ref.mounted) return;
    if (access == null || access.isEmpty) {
      state = const SessionState.signedOut();
      _cleanup = _clearSession().then((_) {}, onError: (Object _) {});
      return;
    }
    _primeHome();
    final cached = _cachedUser();
    if (cached != null) {
      state = SessionState.signedIn(cached);
    }
    await _loadUser();
    _linkWatch();
  }

  Future<String?> _readAccess() async {
    try {
      return await _storage.readAccess();
    } on Object {
      return null;
    }
  }

  UserMe? _cachedUser() {
    try {
      return ref.read(sessionUserCacheProvider).read();
    } on Object {
      return null;
    }
  }

  void _primeHome() {
    ref.read(apiClientProvider).prefetch(homePrefetchRequests());
  }

  void _linkWatch() {
    if (!ref.mounted || !state.isSignedIn) return;
    unawaited(ref.read(watchLinkProvider).link());
  }

  Future<void> _loadUser() async {
    try {
      final me = await ref.read(profileRepositoryProvider).fetchMe();
      if (!ref.mounted) return;
      state = SessionState.signedIn(me);
      unawaited(_cacheUser(me));
      unawaited(_identify(me));
    } on Object catch (error) {
      if (!ref.mounted) return;
      if (isCancelled(error) || statusOf(error) == 401) {
        if (state.isSignedIn) _resetAnalytics();
        await _clearSession();
        if (!ref.mounted) return;
        state = state.status == SessionStatus.signedOut
            ? state
            : const SessionState.signedOut();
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

  Future<void> _cacheUser(UserMe user) async {
    try {
      await ref.read(sessionUserCacheProvider).write(user);
    } on Object {
      return;
    }
  }

  void _resetAnalytics() => ref.read(analyticsProvider).reset();

  Future<void>? _cleanup;

  Future<void> _clearSession() async {
    ref.read(apiClientProvider).clearPrefetch();
    await Future.wait([
      _storage.clear(),
      ref.read(watchLinkProvider).unlink(),
      resetUserScopedState(),
    ]);
  }

  Future<void> _awaitCleanup() async {
    final cleanup = _cleanup;
    _cleanup = null;
    if (cleanup != null) await cleanup;
  }

  Future<void> _signIn(Token token) async {
    await _awaitCleanup();
    await _storage.save(token.accessToken, token.refreshToken);
    _primeHome();
    await _loadUser();
    _linkWatch();
  }

  Future<void> _logIn(Token token, String method) async {
    await _signIn(token);
    if (ref.mounted && state.isSignedIn) {
      ref.track(AnalyticsEvents.userLoggedIn, {AnalyticsProps.method: method});
    }
  }

  Future<void> loginWithPassword(String identifier, String password) async {
    final token = await ref
        .read(authRepositoryProvider)
        .loginWithPassword(identifier.trim(), password);
    await _logIn(token, LoginMethods.password);
  }

  Future<void> loginWithGoogle() async {
    final google = await requestGoogleCode(ref.read(authSheetProvider));
    if (google == null) {
      return;
    }
    final token = await ref
        .read(authRepositoryProvider)
        .exchangeGoogleCode(google.code, google.verifier);
    await _logIn(token, LoginMethods.google);
  }

  Future<void> loginWithApple() async {
    final nonce = createAppleNonce();
    final apple = await ref.read(appleCredentialProvider)(
      hashAppleNonce(nonce),
    );
    if (apple == null) {
      return;
    }
    final token = await ref
        .read(authRepositoryProvider)
        .signInWithApple(
          identityToken: apple.identityToken,
          nonce: nonce,
          authorizationCode: apple.authorizationCode,
          firstName: cleanName(apple.givenName),
          lastName: cleanName(apple.familyName),
        );
    await _logIn(token, LoginMethods.apple);
  }

  Future<void> applyTokens(Token token) => _signIn(token);

  Future<void> refreshUser() => _loadUser();

  void updateUser(UserMe user) {
    if (state.isSignedIn) {
      state = SessionState.signedIn(user);
      unawaited(_cacheUser(user));
    }
  }

  Future<void> logout({bool track = true}) async {
    final refresh = await _readRefresh();
    ref.read(apiClientProvider).resetAuthState();
    if (track && state.isSignedIn) ref.track(AnalyticsEvents.userLoggedOut);
    _resetAnalytics();
    if (refresh != null) {
      unawaited(
        ref
            .read(authRepositoryProvider)
            .logout(refresh)
            .then((_) {}, onError: (Object _) {}),
      );
    }
    await _clearSession();
    if (!ref.mounted) return;
    state = const SessionState.signedOut();
  }

  Future<String?> _readRefresh() async {
    try {
      final refresh = await _storage.readRefresh();
      return refresh == null || refresh.isEmpty ? null : refresh;
    } on Object {
      return null;
    }
  }

  void handleAuthFailure() {
    ref.read(apiClientProvider).clearPrefetch();
    if (state.status == SessionStatus.signedOut) {
      return;
    }
    _resetAnalytics();
    unawaited(ref.read(watchLinkProvider).unlink());
    unawaited(resetUserScopedState());
    state = const SessionState.expired();
  }

  void dismissExpired() {
    if (state.expired) state = const SessionState.signedOut();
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
