import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_field_label.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_dropdown.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';

class HabitTargetValues {
  const HabitTargetValues({
    required this.targetValue,
    required this.targetType,
    required this.publishingType,
  });

  final double targetValue;
  final TargetType targetType;
  final PublishingType publishingType;
}

const _visibilityOptions = [
  PublishingType.public,
  PublishingType.friends,
  PublishingType.private,
];

class HabitTargetForm extends StatefulWidget {
  const HabitTargetForm({
    super.key,
    this.initial,
    required this.unitSuffix,
    required this.submitLabel,
    this.submitIcon,
    required this.onSubmit,
    this.onCancel,
  });

  final HabitTargetValues? initial;
  final String unitSuffix;
  final String submitLabel;
  final Widget? submitIcon;
  final Future<void> Function(HabitTargetValues values) onSubmit;
  final VoidCallback? onCancel;

  @override
  State<HabitTargetForm> createState() => _HabitTargetFormState();
}

class _HabitTargetFormState extends State<HabitTargetForm> {
  late final TextEditingController _target = TextEditingController(
    text: widget.initial == null
        ? ''
        : plainAmount(widget.initial!.targetValue),
  );
  late TargetType _targetType = widget.initial?.targetType ?? TargetType.daily;
  late PublishingType _publishingType =
      widget.initial?.publishingType ?? PublishingType.public;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _target.addListener(_onTargetChanged);
  }

  @override
  void dispose() {
    _target
      ..removeListener(_onTargetChanged)
      ..dispose();
    super.dispose();
  }

  void _onTargetChanged() => setState(() {});

  double? get _parsed => double.tryParse(_target.text.trim());

  bool get _canSubmit => (_parsed ?? 0) > 0 && !_submitting;

  Future<void> _submit() async {
    final value = _parsed;
    if (value == null || !(value > 0) || _submitting) {
      return;
    }
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      await widget.onSubmit(
        HabitTargetValues(
          targetValue: value,
          targetType: _targetType,
          publishingType: _publishingType,
        ),
      );
    } on Object catch (error) {
      if (!mounted || isCancelled(error)) {
        return;
      }
      setState(() => _error = apiErrorMessage(error, 'Failed to save habit'));
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final visibilityIndex = _visibilityOptions.indexOf(_publishingType);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: UiSpace.s3,
          children: [
            Expanded(
              child: UiInput(
                controller: _target,
                label: 'Target${widget.unitSuffix}',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ),
            Expanded(
              child: HabitFieldLabel(
                label: 'Cadence',
                child: UiDropdown<TargetType>(
                  options: const [
                    UiDropdownOption(value: TargetType.daily, label: 'Daily'),
                    UiDropdownOption(value: TargetType.weekly, label: 'Weekly'),
                    UiDropdownOption(
                      value: TargetType.monthly,
                      label: 'Monthly',
                    ),
                  ],
                  value: _targetType,
                  onChanged: _submitting
                      ? null
                      : (value) => setState(() => _targetType = value),
                ),
              ),
            ),
          ],
        ),
        HabitFieldLabel(
          label: 'Visibility',
          child: UiTabs(
            variant: UiTabsVariant.segmented,
            compact: true,
            tabs: const [
              UiTab(
                label: 'Public',
                icon: FaIcon(
                  FontAwesomeIcons.earthAmericas,
                  size: UiIconSize.xs,
                ),
              ),
              UiTab(
                label: 'Friends',
                icon: FaIcon(FontAwesomeIcons.userGroup, size: UiIconSize.xs),
              ),
              UiTab(
                label: 'Private',
                icon: FaIcon(FontAwesomeIcons.lock, size: UiIconSize.xs),
              ),
            ],
            selectedIndex: visibilityIndex,
            onChanged: (index) =>
                setState(() => _publishingType = _visibilityOptions[index]),
          ),
        ),
        if (_error != null)
          UiEmptyState(
            message: _error!,
            messageColor: ui.danger,
            variant: UiEmptyStateVariant.compact,
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: UiSpace.s2,
          children: [
            if (widget.onCancel != null)
              UiButton(
                label: 'Cancel',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.sm,
                onPressed: widget.onCancel,
              ),
            UiButton(
              label: widget.submitLabel,
              size: widget.onCancel == null ? UiButtonSize.md : UiButtonSize.sm,
              loading: _submitting,
              rightIcon: widget.submitIcon,
              fullWidth: widget.onCancel == null,
              onPressed: _canSubmit ? _submit : null,
            ),
          ],
        ),
      ],
    );
  }
}
