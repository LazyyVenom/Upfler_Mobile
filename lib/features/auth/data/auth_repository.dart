import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';

class AuthRepository {
  AuthRepository(this._dio);

  final Dio _dio;

  Future<Token> exchangeGoogleCode(String code) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.googleMobileExchange,
      data: {'code': code},
    );
    return Token.fromJson(res.data!);
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(dioProvider)),
);
