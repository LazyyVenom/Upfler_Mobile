import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/models/user_avatar.dart';

class AvatarRepository {
  AvatarRepository(this._dio);
  final Dio _dio;

  Future<AvatarManifest> fetchManifest() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.avatarsManifest);
    return AvatarManifest.fromJson(res.data!);
  }

  Future<UserAvatar> fetchMe() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.avatarsMe);
    return UserAvatar.fromJson(res.data!);
  }

  Future<UserAvatar> saveMe({
    required PixelAvatarConfig loadout,
    required String svgData,
  }) async {
    final res = await _dio.put<Map<String, dynamic>>(
      Endpoints.avatarsMe,
      data: {'loadout': loadout.toJson(), 'svg_data': svgData},
    );
    return UserAvatar.fromJson(res.data!);
  }
}

final avatarRepositoryProvider = Provider<AvatarRepository>(
  (ref) => AvatarRepository(ref.watch(dioProvider)),
);
