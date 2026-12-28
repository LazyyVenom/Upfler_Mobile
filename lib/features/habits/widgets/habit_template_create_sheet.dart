import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_template_create.dart';
import 'package:upfler_mobile/features/habits/models/habit_unit.dart';
import 'package:upfler_mobile/features/profile/models/category.dart';
import 'package:upfler_mobile/features/habits/providers/habit_templates_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_validation.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_field_label.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_take_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_dropdown.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

Future<void> showHabitTemplateCreateSheet(BuildContext context) async {
  final created = await showUiSheet<NewHabitTemplate>(
    context,
    title: 'New template',
    builder: (sheetContext) => HabitTemplateCreateForm(
      onCreated: (created) => Navigator.of(sheetContext).pop(created),
    ),
  );
  if (created == null || !context.mounted) return;
  await showHabitAddSheet(
    context,
    templateId: created.id,
    name: created.name,
    unitAbbreviation: created.unitAbbreviation,
  );
}

typedef NewHabitTemplate = ({String id, String name, String? unitAbbreviation});

const _habitTypeOptions = [
  UiDropdownOption(value: HabitType.positive, label: 'Positive'),
  UiDropdownOption(value: HabitType.negative, label: 'Negative'),
  UiDropdownOption(value: HabitType.neutral, label: 'Neutral'),
];

class HabitTemplateCreateForm extends ConsumerStatefulWidget {
  const HabitTemplateCreateForm({super.key, required this.onCreated});

  final ValueChanged<NewHabitTemplate> onCreated;

  @override
  ConsumerState<HabitTemplateCreateForm> createState() =>
      _HabitTemplateCreateFormState();
}

class _HabitTemplateCreateFormState
    extends ConsumerState<HabitTemplateCreateForm> {
  final TextEditingController _name = TextEditingController();
  String? _categoryId;
  HabitType _habitType = HabitType.positive;
  String? _unitId;
  String? _error;
  bool _submitting = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    final invalid = validateHabitTemplate(
      name: _name.text,
      categoryId: _categoryId,
      habitType: _habitType,
      unitId: _unitId,
    );
    if (invalid != null) {
      setState(() => _error = invalid);
      return;
    }
    setState(() => _submitting = true);
    try {
      final created = await ref
          .read(myHabitTemplatesProvider.notifier)
          .createTemplate(
            HabitTemplateCreate(
              categoryId: _categoryId!,
              name: _name.text.trim(),
              habitType: _habitType,
              unitId: _unitId!,
            ),
          );
      if (!mounted) {
        return;
      }
      widget.onCreated((
        id: created.id,
        name: created.name,
        unitAbbreviation: ref
            .read(habitUnitsProvider)
            .value
            ?.where((unit) => unit.id == created.unitId)
            .firstOrNull
            ?.abbreviation,
      ));
    } on Object catch (error) {
      if (!mounted || isCancelled(error)) {
        return;
      }
      setState(
        () => _error = apiErrorMessage(error, 'Failed to create template'),
      );
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final categories = ref.watch(habitCategoriesProvider);
    final units = ref.watch(habitUnitsProvider);
    final optionsLoading = categories.isLoading || units.isLoading;
    final optionsError = categories.hasError || units.hasError;
    final optionsReady = !optionsLoading && !optionsError;

    final categoryOptions = [
      for (final c in categories.value ?? const <Category>[])
        UiDropdownOption<String>(value: c.id, label: c.name),
    ];
    final unitOptions = [
      for (final u in units.value ?? const <HabitUnit>[])
        UiDropdownOption<String>(
          value: u.id,
          label: u.abbreviation == null || u.abbreviation!.isEmpty
              ? u.name
              : '${u.name} (${u.abbreviation})',
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s3_5,
      children: [
        UiInput(controller: _name, label: 'Name', autofocus: true),
        HabitFieldLabel(
          label: 'Category',
          child: UiDropdown<String>(
            options: categoryOptions,
            value: _categoryId,
            placeholder: optionsLoading ? 'Loading...' : 'Select a category',
            onChanged: optionsReady
                ? (value) => setState(() => _categoryId = value)
                : null,
          ),
        ),
        HabitFieldLabel(
          label: 'Type',
          child: UiDropdown<HabitType>(
            options: _habitTypeOptions,
            value: _habitType,
            onChanged: (value) => setState(() => _habitType = value),
          ),
        ),
        HabitFieldLabel(
          label: 'Unit',
          child: UiDropdown<String>(
            options: unitOptions,
            value: _unitId,
            placeholder: optionsLoading ? 'Loading...' : 'Select a unit',
            onChanged: optionsReady
                ? (value) => setState(() => _unitId = value)
                : null,
          ),
        ),
        if (optionsError)
          UiFailureInline(
            error: categories.error ?? units.error,
            onRetry: () {
              ref.invalidate(habitCategoriesProvider);
              ref.invalidate(habitUnitsProvider);
            },
          ),
        if (_error != null)
          UiEmptyState(
            message: _error!,
            messageColor: ui.danger,
            variant: UiEmptyStateVariant.compact,
          ),
        UiButton(
          label: 'Create',
          loading: _submitting,
          fullWidth: true,
          onPressed: optionsReady && !_submitting ? _submit : null,
        ),
      ],
    );
  }
}
