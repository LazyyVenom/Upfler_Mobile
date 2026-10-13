import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/learnings/providers/learnings_provider.dart';
import 'package:upfler_mobile/features/learnings/widgets/learning_card.dart';
import 'package:upfler_mobile/features/learnings/widgets/learning_form_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class LearningsScreen extends ConsumerStatefulWidget {
  const LearningsScreen({super.key});

  @override
  ConsumerState<LearningsScreen> createState() => _LearningsScreenState();
}

class _LearningsScreenState extends ConsumerState<LearningsScreen> {
  String _category = 'all';

  Future<void> _delete(Learning item) async {
    final confirmed = await showUiConfirm(
      context,
      title: 'Delete "${item.title}"?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    try {
      await ref.read(learningsProvider.notifier).remove(item.id);
    } on Object catch (error) {
      if (!mounted) return;
      UiToast.of(context)
          .push(text: apiErrorMessage(error, 'Could not delete learning'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final learnings = ref.watch(learningsProvider);
    final items = learnings.value ?? const <Learning>[];
    final categories = <String>{
      for (final item in items)
        if (item.category != null && item.category!.isNotEmpty) item.category!,
    }.toList();
    final active = categories.contains(_category) ? _category : 'all';
    final filtered = active == 'all'
        ? items
        : items.where((item) => item.category == active).toList();
    final tabKeys = ['all', ...categories];
    final tabs = [
      for (final key in tabKeys)
        UiTab(
          label: key == 'all' ? 'All Learnings' : '#$key',
          count: key == 'all'
              ? items.length
              : items.where((item) => item.category == key).length,
        ),
    ];

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: () async {
            ref.invalidate(learningsProvider);
            await ref.read(learningsProvider.future);
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              UiPageHeader(
                title: 'Learnings',
                actions: [
                  UiButton(
                    label: 'Add Learning',
                    size: UiButtonSize.sm,
                    leftIcon: const FaIcon(FontAwesomeIcons.plus, size: 10),
                    onPressed: () => showLearningFormSheet(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (categories.isNotEmpty) ...[
                UiTabs(
                  tabs: tabs,
                  selectedIndex: tabKeys.indexOf(active),
                  onChanged: (index) =>
                      setState(() => _category = tabKeys[index]),
                  variant: UiTabsVariant.underline,
                  compact: true,
                ),
                const SizedBox(height: 16),
              ],
              _body(context, learnings, filtered),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    AsyncValue<List<Learning>> learnings,
    List<Learning> filtered,
  ) {
    final ui = context.ui;
    if (learnings.isLoading && !learnings.hasValue) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: Text(
            'Loading learnings...',
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textMuted,
            ),
          ),
        ),
      );
    }
    if (learnings.hasError && !learnings.hasValue) {
      return Column(
        children: [
          Text(
            apiErrorMessage(learnings.error!, 'Failed to fetch learnings'),
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          UiButton(
            label: 'Retry',
            variant: UiButtonVariant.outline,
            size: UiButtonSize.xs,
            onPressed: () => ref.invalidate(learningsProvider),
          ),
        ],
      );
    }
    if (filtered.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: ui.surfaceRaised,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: ui.border),
        ),
        child: Column(
          children: [
            FaIcon(FontAwesomeIcons.lightbulb, size: 20, color: ui.textMuted),
            const SizedBox(height: 12),
            Text(
              'No learnings recorded yet',
              style: uiTextStyle(
                context,
                fontSize: 14,
                lineHeight: 18,
                color: ui.textHeading,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Capture insights and takeaways as you study, work, and build habits. You can also attach them directly to your social posts!',
              textAlign: TextAlign.center,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.textMuted,
              ),
            ),
            const SizedBox(height: 16),
            UiButton(
              label: 'Record First Learning',
              size: UiButtonSize.sm,
              onPressed: () => showLearningFormSheet(context),
            ),
          ],
        ),
      );
    }
    return Column(
      children: [
        for (final item in filtered)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: LearningCard(
              item: item,
              onEdit: () => showLearningFormSheet(context, editItem: item),
              onDelete: () => _delete(item),
            ),
          ),
      ],
    );
  }
}
