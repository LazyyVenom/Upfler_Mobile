import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';

import 'package:upfler_mobile/features/gamification/providers/reward_announcer.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/learnings/providers/learning_categories_provider.dart';
import 'package:upfler_mobile/features/learnings/providers/learnings_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_suggestion_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_visibility_toggle.dart';

Future<void> showLearningFormSheet(BuildContext context, {Learning? editItem}) {
  return showUiSheet<void>(
    context,
    title: editItem == null ? 'New Learning Takeaway' : 'Edit Learning',
    builder: (_) => LearningForm(editItem: editItem),
  );
}

class LearningForm extends ConsumerStatefulWidget {
  const LearningForm({super.key, this.editItem});

  final Learning? editItem;

  @override
  ConsumerState<LearningForm> createState() => _LearningFormState();
}

class _LearningFormState extends ConsumerState<LearningForm> {
  late final _title = TextEditingController(text: widget.editItem?.title ?? '');
  late final _category = TextEditingController(
    text: widget.editItem?.category ?? '',
  );
  late final _takeaway = TextEditingController(
    text: widget.editItem?.takeaway ?? '',
  );
  late PublishingType _publishing =
      widget.editItem?.publishingType ?? PublishingType.private;
  String? _error;
  bool _submitting = false;

  @override
  void dispose() {
    _title.dispose();
    _category.dispose();
    _takeaway.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final title = _title.text.trim();
    final takeaway = _takeaway.text.trim();
    if (_submitting || title.isEmpty) return;
    final category = _category.text.trim();
    setState(() {
      _submitting = true;
      _error = null;
    });
    final notifier = ref.read(learningsProvider.notifier);
    try {
      final editItem = widget.editItem;
      if (editItem == null) {
        final created = await notifier.add(
          LearningCreate(
            title: title,
            takeaway: takeaway.isEmpty ? null : takeaway,
            category: category.isEmpty ? null : category,
            publishingType: _publishing,
          ),
        );
        if (mounted) {
          announceRewardsAndSyncXp(context, ref, created.rewards);
        }
      } else {
        await notifier.edit(
          editItem.id,
          LearningUpdate(
            title: title,
            takeaway: takeaway.isEmpty ? null : takeaway,
            category: category.isEmpty ? null : category,
            clearTakeaway: takeaway.isEmpty,
            clearCategory: category.isEmpty,
            publishingType: _publishing,
          ),
        );
      }
      if (mounted) Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = apiErrorMessage(error, 'Failed to save learning');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        UiInput(
          label: 'Topic / Title',
          controller: _title,
          hint: 'e.g. Distributed Consensus',
          maxLength: 200,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: UiSpace.s3),
        UiSuggestionInput(
          label: 'Category',
          controller: _category,
          hint: '(optional)',
          maxLength: 100,
          suggestions:
              ref.watch(learningCategoriesProvider).value ?? const <String>[],
        ),
        const SizedBox(height: UiSpace.s3),
        UiInput(
          label: 'Takeaway',
          controller: _takeaway,
          hint: '(optional)',
          maxLength: 5000,
          minLines: 3,
          maxLines: 6,
        ),
        const SizedBox(height: UiSpace.s3),
        Row(
          children: [
            const UiText(
              'Visibility',
              size: UiTextSize.xs,
              weight: UiWeight.semibold,
            ),
            const Spacer(),
            UiVisibilityToggle(
              value: _publishing,
              onChanged: (value) => setState(() => _publishing = value),
            ),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: UiSpace.s3),
          UiText(_error!, size: UiTextSize.xs, color: ui.danger),
        ],
        const SizedBox(height: UiSpace.s5),
        Row(
          children: [
            Expanded(
              child: UiButton(
                label: 'Cancel',
                variant: UiButtonVariant.ghost,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: UiSpace.s3),
            Expanded(
              child: UiButton(
                label: 'Save Learning',
                loading: _submitting,
                onPressed: _title.text.trim().isEmpty ? null : _submit,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
