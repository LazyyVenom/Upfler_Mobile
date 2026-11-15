import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/learnings/providers/learnings_provider.dart';
import 'package:upfler_mobile/features/learnings/widgets/learning_card.dart';
import 'package:upfler_mobile/features/learnings/widgets/learning_form_sheet.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/profile_tab_list.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

List<Learning> visibleLearnings(PublicProfile profile) {
  final items = [for (final list in profile.learnings.values) ...list]
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  return items;
}

void _openLearning(BuildContext context, String learningId) =>
    context.push(tabPath(context, 'learnings/$learningId'));

class LearningsTab extends StatelessWidget {
  const LearningsTab({super.key, required this.profile, required this.mine});

  final PublicProfile profile;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    if (mine) return const _MyLearnings();
    final items = visibleLearnings(profile);
    return ProfileTabList(
      children: [
        if (items.isEmpty)
          const ProfileTabEmpty(
            message: 'No learnings yet',
            description: 'Lessons they share will show up here.',
            icon: FontAwesomeIcons.lightbulb,
          ),
        for (final item in items)
          LearningCard(
            key: ValueKey(item.id),
            item: item,
            onTap: () => _openLearning(context, item.id),
          ),
      ],
    );
  }
}

class _MyLearnings extends ConsumerWidget {
  const _MyLearnings();

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Learning item,
  ) async {
    final confirmed = await showUiConfirm(
      context,
      title: 'Delete "${item.title}"?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    try {
      await ref.read(learningsProvider.notifier).remove(item.id);
    } on Object catch (error) {
      if (!context.mounted) return;
      UiToast.of(context)
          .push(text: apiErrorMessage(error, 'Could not delete learning'));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final learnings = ref.watch(learningsProvider);
    if (learnings.isLoading && !learnings.hasValue) {
      return const UiSkeletonList(rows: 4);
    }
    final items = learnings.value ?? const <Learning>[];
    return ProfileTabList(
      action: items.isEmpty
          ? null
          : ProfileTabAction(
              label: 'New learning',
              onTap: () => showLearningFormSheet(context),
            ),
      children: [
        if (learnings.hasError && !learnings.hasValue)
          UiEmptyState(
            message: apiErrorMessage(
              learnings.error!,
              'Could not load learnings',
            ),
            variant: UiEmptyStateVariant.compact,
            actionLabel: 'Retry',
            onAction: () => ref.invalidate(learningsProvider),
          )
        else if (items.isEmpty)
          ProfileTabEmpty(
            message: 'No learnings yet',
            description: 'Capture a lesson worth remembering.',
            icon: FontAwesomeIcons.lightbulb,
            actionLabel: 'Add learning',
            onAction: () => showLearningFormSheet(context),
          ),
        for (final item in items)
          LearningCard(
            key: ValueKey(item.id),
            item: item,
            showVisibility: true,
            onTap: () => _openLearning(context, item.id),
            onEdit: () => showLearningFormSheet(context, editItem: item),
            onDelete: () => _delete(context, ref, item),
          ),
      ],
    );
  }
}
