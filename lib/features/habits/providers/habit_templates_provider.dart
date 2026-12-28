import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/pagination.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/data/habit_templates_repository.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/models/habit_template_create.dart';
import 'package:upfler_mobile/features/habits/models/habit_unit.dart';
import 'package:upfler_mobile/features/profile/data/interests_repository.dart';
import 'package:upfler_mobile/features/profile/models/category.dart';

const habitTemplateSidebarPageSize = 50;

typedef HabitTemplateQuery = ({String? categoryId, String? searchQuery});

final habitTemplateSearchProvider = FutureProvider.autoDispose
    .family<List<HabitTemplate>, HabitTemplateQuery>((ref, query) async {
      ref.watch(currentUsernameProvider);
      final page = await ref
          .watch(habitTemplatesRepositoryProvider)
          .fetch(
            categoryId: query.categoryId,
            searchQuery: query.searchQuery,
            page: 1,
            size: habitTemplateSidebarPageSize,
          );
      if (ref.mounted &&
          query.categoryId == null &&
          query.searchQuery == null) {
        ref.keepAlive();
      }
      return page.items;
    });

class MyHabitTemplatesNotifier extends AsyncNotifier<List<HabitTemplate>> {
  @override
  Future<List<HabitTemplate>> build() {
    final username = ref.watch(currentUsernameProvider);
    if (username == null) {
      return Future.value(const []);
    }
    return _fetch();
  }

  Future<List<HabitTemplate>> _fetch() {
    return fetchAllPages(
      ref.read(dioProvider),
      Endpoints.habitsTemplatesMe,
      HabitTemplate.fromJson,
    );
  }

  Future<void> refresh() async {
    final user = ref.read(currentUsernameProvider);
    final next = await AsyncValue.guard(_fetch);
    if (!ref.isCurrentUser(user)) return;
    state = next;
  }

  Future<HabitTemplateCreated> createTemplate(
    HabitTemplateCreate request,
  ) async {
    final user = ref.read(currentUsernameProvider);
    final created = await ref
        .read(habitTemplatesRepositoryProvider)
        .create(request);
    if (!ref.isCurrentUser(user)) return created;
    ref.invalidate(habitTemplateSearchProvider);
    await refresh();
    return created;
  }
}

final myHabitTemplatesProvider =
    AsyncNotifierProvider<MyHabitTemplatesNotifier, List<HabitTemplate>>(
      MyHabitTemplatesNotifier.new,
    );

final habitCategoriesProvider = FutureProvider.autoDispose<List<Category>>((
  ref,
) async {
  final page = await ref.watch(interestsRepositoryProvider).fetchCategories();
  return page.items;
});

final habitUnitsProvider = FutureProvider.autoDispose<List<HabitUnit>>((ref) {
  return ref.watch(habitsRepositoryProvider).fetchUnits();
});
