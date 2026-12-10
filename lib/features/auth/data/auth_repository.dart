import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';

class AuthRepository {
  AuthRepository(this._dio);

  final Dio _dio;

  Future<Token> loginWithPassword(String identifier, String password) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.login,
      data: {'identifier': identifier, 'password': password},
    );
    return Token.fromJson(res.data!);
  }

  Future<Token> exchangeGoogleCode(String code, String verifier) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.googleExchange,
      data: {'code': code, 'code_verifier': verifier},
    );
    return Token.fromJson(res.data!);
  }

  Future<Token> signInWithApple({
    required String identityToken,
    required String nonce,
    String? authorizationCode,
    String? firstName,
    String? lastName,
  }) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.appleSignIn,
      data: {
        'identity_token': identityToken,
        'nonce': nonce,
        'authorization_code': ?authorizationCode,
        'first_name': ?firstName,
        'last_name': ?lastName,
      },
    );
    return Token.fromJson(res.data!);
  }

  Future<Token> watchDeviceToken() async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.deviceToken,
      data: {'client': 'watch'},
    );
    return Token.fromJson(res.data!);
  }

  Future<void> logout(String refreshToken) async {
    await _dio.post<void>(
      Endpoints.logout,
      data: {'refresh_token': refreshToken},
    );
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(dioProvider)),
);
