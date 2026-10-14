import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/gamification/providers/reward_announcer.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/learnings/providers/learnings_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
    if (_submitting || title.isEmpty || takeaway.isEmpty) return;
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
            takeaway: takeaway,
            category: category.isEmpty ? null : category,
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
            takeaway: takeaway,
            category: category.isEmpty ? null : category,
            clearCategory: category.isEmpty,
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
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        UiInput(
          label: 'Category tag',
          controller: _category,
          hint: 'e.g. System Design, Health',
        ),
        const SizedBox(height: 12),
        UiInput(
          label: 'Takeaway',
          controller: _takeaway,
          hint: 'What is the core insight, takeaway, or lesson you learned?',
          minLines: 3,
          maxLines: 6,
          onChanged: (_) => setState(() {}),
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Text(
            _error!,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.danger,
            ),
          ),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: UiButton(
                label: 'Cancel',
                variant: UiButtonVariant.ghost,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: UiButton(
                label: 'Save Learning',
                loading: _submitting,
                onPressed:
                    _title.text.trim().isEmpty || _takeaway.text.trim().isEmpty
                    ? null
                    : _submit,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
