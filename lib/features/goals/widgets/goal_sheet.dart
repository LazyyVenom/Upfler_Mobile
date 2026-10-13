import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';
import 'package:upfler_mobile/features/goals/providers/goals_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

Future<void> showGoalSheet(BuildContext context, {Goal? goal}) {
  return showUiSheet<void>(
    context,
    title: goal == null ? 'Add Goal' : 'Edit Goal',
    builder: (_) => GoalForm(goal: goal),
  );
}

class GoalForm extends ConsumerStatefulWidget {
  const GoalForm({super.key, this.goal});

  final Goal? goal;

  @override
  ConsumerState<GoalForm> createState() => _GoalFormState();
}

class _GoalFormState extends ConsumerState<GoalForm> {
  late final TextEditingController _title = TextEditingController(
    text: widget.goal?.title ?? '',
  );
  late final TextEditingController _description = TextEditingController(
    text: widget.goal?.description ?? '',
  );
  late final TextEditingController _quote = TextEditingController(
    text: widget.goal?.quote ?? '',
  );
  late PublishingType _publishing =
      widget.goal?.publishingType ?? PublishingType.private;
  bool _saving = false;
  bool _deleting = false;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _quote.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final title = _title.text.trim();
    if (title.isEmpty || _saving) {
      return;
    }
    final description = _description.text.trim();
    final quote = _quote.text.trim();
    final goal = widget.goal;
    final controller = ref.read(goalsProvider.notifier);
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      if (goal == null) {
        await controller.create(
          GoalCreate(
            title: title,
            description: description.isEmpty ? null : description,
            quote: quote.isEmpty ? null : quote,
            publishingType: _publishing,
          ),
        );
      } else {
        await controller.update(
          goal.id,
          GoalUpdate(
            title: title,
            description: description.isEmpty ? null : description,
            clearDescription: description.isEmpty,
            quote: quote.isEmpty ? null : quote,
            clearQuote: quote.isEmpty,
            publishingType: _publishing,
          ),
        );
      }
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = apiErrorMessage(
            error,
            goal == null ? 'Failed to create goal' : 'Failed to update goal',
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _delete() async {
    final goal = widget.goal;
    if (goal == null || _deleting) {
      return;
    }
    setState(() {
      _deleting = true;
      _error = null;
    });
    try {
      await ref.read(goalsProvider.notifier).delete(goal.id);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = apiErrorMessage(error, 'Failed to delete goal'),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _deleting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final isEdit = widget.goal != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        UiInput(
          controller: _title,
          label: 'Title',
          maxLength: 200,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        UiInput(
          controller: _description,
          label: 'Description',
          maxLength: 2000,
          minLines: 3,
          maxLines: 3,
        ),
        const SizedBox(height: 16),
        UiInput(controller: _quote, label: 'Quote', maxLength: 500),
        const SizedBox(height: 16),
        Row(
          children: [
            Text(
              'Visibility',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: ui.text,
              ),
            ),
            const Spacer(),
            UiPublishingToggle(
              value: _publishing,
              onChanged: (value) => setState(() => _publishing = value),
            ),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Text(_error!, style: TextStyle(fontSize: 12, color: ui.danger)),
        ],
        const SizedBox(height: 16),
        Row(
          spacing: 8,
          children: [
            if (isEdit)
              UiButton(
                label: 'Delete',
                variant: UiButtonVariant.danger,
                size: UiButtonSize.sm,
                loading: _deleting,
                leftIcon: const FaIcon(FontAwesomeIcons.trash, size: 10),
                onPressed: _delete,
              ),
            const Spacer(),
            UiButton(
              label: 'Cancel',
              variant: UiButtonVariant.outline,
              size: UiButtonSize.sm,
              onPressed: () => Navigator.of(context).pop(),
            ),
            UiButton(
              label: isEdit ? 'Save' : 'Add Goal',
              size: UiButtonSize.sm,
              loading: _saving,
              onPressed: _title.text.trim().isEmpty ? null : _submit,
            ),
          ],
        ),
      ],
    );
  }
}
