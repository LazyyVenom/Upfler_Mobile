import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/models/user_search.dart';

final userSearchProvider = FutureProvider.autoDispose
    .family<List<UserSearch>, String>((ref, query) async {
      final page = await ref
          .read(profileRepositoryProvider)
          .searchUsers(query: query);
      return page.items;
    });
