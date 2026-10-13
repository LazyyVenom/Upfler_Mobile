import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/features/auth/models/google_mobile_request.dart';
import 'package:upfler_mobile/features/auth/models/login_request.dart';
import 'package:upfler_mobile/features/auth/models/register_request.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';

class AuthRepository {
  AuthRepository(this._dio);

  final Dio _dio;

  Future<Token> login(LoginRequest request) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.login,
      data: request.toJson(),
    );
    return Token.fromJson(res.data!);
  }

  Future<Token> register(RegisterRequest request) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.register,
      data: request.toJson(),
    );
    return Token.fromJson(res.data!);
  }

  Future<Token> loginWithGoogle(GoogleMobileRequest request) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.googleMobile,
      data: request.toJson(),
    );
    return Token.fromJson(res.data!);
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(dioProvider)),
);
