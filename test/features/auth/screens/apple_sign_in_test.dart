import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/features/auth/data/apple_auth.dart';
import 'package:upfler_mobile/features/auth/data/auth_repository.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';
import 'package:upfler_mobile/features/auth/screens/login_screen.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/utils/external_links.dart';
import 'package:upfler_mobile/shared/widgets/apple_sign_in_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/in_memory_token_storage.dart';
import '../../../support/test_app.dart';
import '../auth_fonts.dart';

const _me = <String, dynamic>{
  'email': 'demo@upfler.test',
  'username': 'demo',
  'first_name': 'Demo',
  'xp_points': 0,
  'timezone': 'UTC',
};

typedef AppleCall = ({
  String identityToken,
  String nonce,
  String? authorizationCode,
  String? firstName,
  String? lastName,
});

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.error});

  final Object? error;
  final calls = <AppleCall>[];

  @override
  Future<Token> signInWithApple({
    required String identityToken,
    required String nonce,
    String? authorizationCode,
    String? firstName,
    String? lastName,
  }) async {
    calls.add((
      identityToken: identityToken,
      nonce: nonce,
      authorizationCode: authorizationCode,
      firstName: firstName,
      lastName: lastName,
    ));
    final failure = error;
    if (failure != null) {
      throw failure;
    }
    return Token.fromJson(const {
      'access_token': 'apple-access',
      'refresh_token': 'apple-refresh',
      'token_type': 'bearer',
    });
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

AppleCredentialRequest _credential(
  List<String> hashedNonces, {
  String? givenName = 'Ada',
  String? familyName = 'Lovelace',
}) {
  return (hashedNonce) async {
    hashedNonces.add(hashedNonce);
    return (
      identityToken: 'apple-identity-token',
      authorizationCode: 'c.0.code',
      givenName: givenName,
      familyName: familyName,
    );
  };
}

DioException _apiError(int status, String detail) {
  final options = RequestOptions(path: '/auth/apple');
  return DioException(
    requestOptions: options,
    response: Response(
      requestOptions: options,
      statusCode: status,
      data: {'detail': detail},
    ),
    type: DioExceptionType.badResponse,
  );
}

Future<void> _pump(
  WidgetTester tester, {
  bool available = true,
  AppleCredentialRequest? credential,
  FakeAuthRepository? repository,
  InMemoryTokenStorage? storage,
  Analytics? analytics,
  LinkOpener? opener,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  final overrides = await testOverrides(
    adapter: FakeResponderAdapter((_) => (200, _me)),
    storage: storage,
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        appleSignInAvailableProvider.overrideWithValue(available),
        appleCredentialProvider.overrideWithValue(
          credential ?? _credential([]),
        ),
        authRepositoryProvider.overrideWithValue(
          repository ?? FakeAuthRepository(),
        ),
        if (analytics != null) analyticsProvider.overrideWithValue(analytics),
        if (opener != null) linkOpenerProvider.overrideWithValue(opener),
      ],
      child: MaterialApp(
        theme: themeFor(brightness, AccentId.indigo),
        home: const UiToastHost(child: LoginScreen()),
      ),
    ),
  );
}

UiButton _button(WidgetTester tester, String label) =>
    tester.widget<UiButton>(find.widgetWithText(UiButton, label));

void main() {
  useAuthFonts();

  testWidgets('shows Apple above Google as a black button in light mode', (
    tester,
  ) async {
    await _pump(tester);

    expect(find.byType(AppleSignInButton), findsOneWidget);
    final apple = _button(tester, 'Continue with Apple');
    expect(apple.backgroundColor, Colors.black);
    expect(apple.foregroundColor, Colors.white);
    expect(apple.size, _button(tester, 'Continue with Google').size);
    expect(
      tester.getSize(find.byType(AppleSignInButton)),
      tester.getSize(find.widgetWithText(UiButton, 'Continue with Google')),
    );
    expect(
      tester.getTopLeft(find.text('Continue with Apple')).dy,
      lessThan(tester.getTopLeft(find.text('Continue with Google')).dy),
    );
  });

  testWidgets('uses a white Apple button in dark mode', (tester) async {
    await _pump(tester, brightness: Brightness.dark);

    final apple = _button(tester, 'Continue with Apple');
    expect(apple.backgroundColor, Colors.white);
    expect(apple.foregroundColor, Colors.black);
  });

  testWidgets('hides Apple when it is not available', (tester) async {
    await _pump(tester, available: false);

    expect(find.text('Continue with Apple'), findsNothing);
    expect(find.text('Continue with Google'), findsOneWidget);
  });

  testWidgets('sends the raw nonce, code and name and stores the session', (
    tester,
  ) async {
    final hashed = <String>[];
    final repository = FakeAuthRepository();
    final storage = InMemoryTokenStorage();
    final analytics = FakeAnalytics();
    await _pump(
      tester,
      credential: _credential(hashed, givenName: ' Ada ', familyName: ''),
      repository: repository,
      storage: storage,
      analytics: analytics,
    );

    await tester.tap(find.text('Continue with Apple'));
    await tester.pumpAndSettle();

    final call = repository.calls.single;
    expect(call.identityToken, 'apple-identity-token');
    expect(call.authorizationCode, 'c.0.code');
    expect(call.firstName, 'Ada');
    expect(call.lastName, isNull);
    expect(call.nonce, hasLength(32));
    expect(hashed.single, sha256.convert(utf8.encode(call.nonce)).toString());
    expect(await storage.readAccess(), 'apple-access');
    expect(await storage.readRefresh(), 'apple-refresh');
    final login = analytics.events.singleWhere(
      (e) => e.name == 'user_logged_in',
    );
    expect(login.properties['method'], 'apple');
  });

  testWidgets('each attempt uses a fresh nonce', (tester) async {
    final hashed = <String>[];
    final repository = FakeAuthRepository(error: _apiError(401, 'Nope'));
    await _pump(
      tester,
      credential: _credential(hashed),
      repository: repository,
    );

    await tester.tap(find.text('Continue with Apple'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    await tester.tap(find.text('Continue with Apple'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));

    expect(repository.calls, hasLength(2));
    expect(repository.calls[0].nonce, isNot(repository.calls[1].nonce));
    expect(hashed[0], isNot(hashed[1]));
  });

  testWidgets('cancelling Apple stops loading without an error', (
    tester,
  ) async {
    final repository = FakeAuthRepository();
    await _pump(tester, credential: (_) async => null, repository: repository);

    await tester.tap(find.text('Continue with Apple'));
    await tester.pumpAndSettle();

    expect(repository.calls, isEmpty);
    expect(find.text('Apple sign-in failed'), findsNothing);
    final apple = _button(tester, 'Continue with Apple');
    expect(apple.loading, isFalse);
    expect(apple.onPressed, isNotNull);
  });

  testWidgets('shows a toast when Apple authorization fails', (tester) async {
    final repository = FakeAuthRepository();
    await _pump(
      tester,
      credential: (_) async => throw const AppleAuthException(),
      repository: repository,
    );

    await tester.tap(find.text('Continue with Apple'));
    await tester.pumpAndSettle();

    expect(find.text('Apple sign-in failed'), findsOneWidget);
    expect(repository.calls, isEmpty);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('shows the API error when the backend rejects the token', (
    tester,
  ) async {
    const detail =
        'An account with this email exists. Log in with your password.';
    await _pump(
      tester,
      repository: FakeAuthRepository(error: _apiError(409, detail)),
    );

    await tester.tap(find.text('Continue with Apple'));
    await tester.pumpAndSettle();

    expect(find.text(detail), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('opens the terms and privacy pages', (tester) async {
    final opened = <Uri>[];
    await _pump(
      tester,
      opener: (uri) async {
        opened.add(uri);
        return true;
      },
    );

    expect(find.text('By continuing you agree to our '), findsOneWidget);
    await tester.tap(find.text('Terms'));
    await tester.tap(find.text('Privacy Policy'));
    await tester.pump();

    expect(opened, [
      Uri.parse('https://upfler.com/terms'),
      Uri.parse('https://upfler.com/privacy'),
    ]);
  });

  testWidgets('a link that cannot open shows a toast', (tester) async {
    await _pump(tester, opener: (uri) async => false);

    await tester.tap(find.text('Terms'));
    await tester.pumpAndSettle();

    expect(find.text('Could not open link'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  test('nonces are random and hashed as SHA-256 hex', () {
    final a = createAppleNonce();
    final b = createAppleNonce();
    expect(a, hasLength(32));
    expect(a, isNot(b));
    expect(RegExp(r'^[A-Za-z0-9._-]{32}$').hasMatch(a), isTrue);
    expect(
      hashAppleNonce('abc'),
      'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
    );
  });

  test('the repository posts the Apple credential to the backend', () async {
    final adapter = FakeResponderAdapter(
      (_) => (
        200,
        {'access_token': 'a', 'refresh_token': 'r', 'token_type': 'bearer'},
      ),
    );
    final container = ProviderContainer(
      overrides: await testOverrides(adapter: adapter),
    );
    addTearDown(container.dispose);

    final token = await container
        .read(authRepositoryProvider)
        .signInWithApple(
          identityToken: 'id-token',
          nonce: 'raw-nonce',
          authorizationCode: 'code',
          firstName: 'Ada',
        );

    expect(token.accessToken, 'a');
    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/auth/apple');
    expect(request.data, {
      'identity_token': 'id-token',
      'nonce': 'raw-nonce',
      'authorization_code': 'code',
      'first_name': 'Ada',
    });
  });
}
