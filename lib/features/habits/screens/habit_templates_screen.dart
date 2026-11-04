import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/habits/providers/habit_templates_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/start_new_habit_section.dart';
import 'package:upfler_mobile/features/habits/widgets/your_habit_templates_section.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';

class HabitTemplatesScreen extends ConsumerWidget {
  const HabitTemplatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return UiPage(
      appBar: const UiAppBar(title: 'Habit templates'),
      onRefresh: () async {
        ref.invalidate(habitTemplateSearchProvider);
        await ref.read(myHabitTemplatesProvider.notifier).refresh();
      },
      body: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          UiSpace.s4,
          UiSpace.s3,
          UiSpace.s4,
          UiSpace.s8,
        ),
        children: const [
          UiSectionCard(
            heading: 'All templates',
            child: StartNewHabitSection(),
          ),
          SizedBox(height: UiSpace.s3),
          UiSectionCard(
            heading: 'Your templates',
            child: YourHabitTemplatesSection(),
          ),
        ],
      ),
    );
  }
}
