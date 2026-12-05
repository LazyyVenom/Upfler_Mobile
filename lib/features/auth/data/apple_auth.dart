import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

typedef AppleCredential = ({
  String identityToken,
  String authorizationCode,
  String? givenName,
  String? familyName,
});

typedef AppleCredentialRequest = Future<AppleCredential?> Function(
  String hashedNonce,
);

class AppleAuthException implements Exception {
  const AppleAuthException();

  String get message => 'Apple sign-in failed';

  @override
  String toString() => 'AppleAuthException()';
}

Future<AppleCredential?> _systemAppleCredential(String hashedNonce) async {
  final AuthorizationCredentialAppleID credential;
  try {
    credential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: hashedNonce,
    );
  } on SignInWithAppleAuthorizationException catch (error) {
    if (error.code == AuthorizationErrorCode.canceled) {
      return null;
    }
    throw const AppleAuthException();
  } on SignInWithAppleException {
    throw const AppleAuthException();
  }
  final identityToken = credential.identityToken;
  if (identityToken == null || identityToken.isEmpty) {
    throw const AppleAuthException();
  }
  return (
    identityToken: identityToken,
    authorizationCode: credential.authorizationCode,
    givenName: credential.givenName,
    familyName: credential.familyName,
  );
}

final appleCredentialProvider = Provider<AppleCredentialRequest>(
  (ref) => _systemAppleCredential,
);

final appleSignInAvailableProvider = Provider<bool>(
  (ref) => !kIsWeb && Platform.isIOS,
);

const _nonceAlphabet =
    '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-._';

String createAppleNonce([Random? random]) {
  final source = random ?? Random.secure();
  return String.fromCharCodes(
    List.generate(
      32,
      (_) => _nonceAlphabet.codeUnitAt(source.nextInt(_nonceAlphabet.length)),
    ),
  );
}

String hashAppleNonce(String nonce) =>
    sha256.convert(utf8.encode(nonce)).toString();

String? cleanName(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}
