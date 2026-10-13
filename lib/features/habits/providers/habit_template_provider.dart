import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/habits/data/habit_templates_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';

final habitTemplateProvider = FutureProvider.autoDispose
    .family<HabitTemplate, String>((ref, templateId) {
      return ref.watch(habitTemplatesRepositoryProvider).fetchOne(templateId);
    }, retry: (_, _) => null);
