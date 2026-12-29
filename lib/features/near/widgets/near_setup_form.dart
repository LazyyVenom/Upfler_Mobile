import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/analytics/replay_mask.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_field_label.dart';
import 'package:upfler_mobile/features/near/models/near.dart';
import 'package:upfler_mobile/features/near/providers/near_providers.dart';
import 'package:upfler_mobile/features/near/widgets/city_picker_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_date_picker.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const _cityLimitMessage = 'You can change your city twice a month';

class NearSetupForm extends ConsumerStatefulWidget {
  const NearSetupForm({
    super.key,
    required this.settings,
    required this.submitLabel,
    this.onSaved,
  });

  final NearSettings settings;
  final String submitLabel;
  final VoidCallback? onSaved;

  @override
  ConsumerState<NearSetupForm> createState() => _NearSetupFormState();
}

class _NearSetupFormState extends ConsumerState<NearSetupForm> {
  late City? _city = widget.settings.city;
  DateTime? _birthDate;
  bool _saving = false;
  String? _error;

  bool get _needsBirthDate => !widget.settings.adultConfirmed;

  bool get _canSubmit =>
      !_saving && _city != null && (!_needsBirthDate || _birthDate != null);

  Future<void> _pickBirthDate() async {
    final now = ref.read(clockProvider)();
    final picked = await showUiDatePicker(
      context,
      initial: _birthDate ?? DateTime(now.year - 20),
      first: DateTime(1900),
      last: now,
    );
    if (picked != null && mounted) setState(() => _birthDate = picked);
  }

  Future<void> _pickCity() async {
    final picked = await showCityPicker(context);
    if (picked != null && mounted) setState(() => _city = picked);
  }

  Future<void> _submit() async {
    final birthDate = _birthDate;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(nearSettingsProvider.notifier)
          .turnOn(
            city: _city!,
            birthDate: _needsBirthDate && birthDate != null
                ? dateKey(birthDate)
                : null,
          );
      if (mounted) widget.onSaved?.call();
    } on Object catch (error) {
      if (!mounted || isCancelled(error)) return;
      final cityLimit = widget.settings.city != null && statusOf(error) == 429;
      setState(
        () => _error = cityLimit
            ? _cityLimitMessage
            : apiErrorMessage(error, 'Could not save. Try again.'),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final birthDate = _birthDate;
    final error = _error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        if (_needsBirthDate)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: UiSpace.s1_5,
            children: [
              HabitFieldLabel(
                label: 'Birth date',
                child: ReplayMask(
                  child: _PickField(
                    label: 'Birth date',
                    value: birthDate == null
                        ? null
                        : DateFormat('d MMMM y').format(birthDate),
                    placeholder: 'Choose',
                    onTap: _pickBirthDate,
                  ),
                ),
              ),
              UiText(
                "Only for people 18 and over. We don't keep the date.",
                size: UiTextSize.xs,
                color: ui.textMuted,
              ),
            ],
          ),
        HabitFieldLabel(
          label: 'City',
          child: _PickField(
            label: 'City',
            value: _city?.label,
            placeholder: 'Search your city',
            onTap: _pickCity,
          ),
        ),
        if (error != null) UiText(error, size: UiTextSize.sm, color: ui.danger),
        UiButton(
          label: widget.submitLabel,
          fullWidth: true,
          loading: _saving,
          onPressed: _canSubmit ? _submit : null,
        ),
      ],
    );
  }
}

class _PickField extends StatelessWidget {
  const _PickField({
    required this.label,
    required this.value,
    required this.placeholder,
    required this.onTap,
  });

  final String label;
  final String? value;
  final String placeholder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Semantics(
      button: true,
      label: label,
      child: UiPressable(
        onTap: onTap,
        builder: (context, pressed) => Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: UiSpace.s3_5),
          decoration: BoxDecoration(
            color: ui.surface,
            borderRadius: UiRadius.brXl,
            border: Border.all(color: pressed ? ui.accent : ui.border),
          ),
          child: Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: UiText(
                  value ?? placeholder,
                  size: UiTextSize.sm,
                  color: value == null ? ui.textMuted : ui.text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              FaIcon(
                FontAwesomeIcons.chevronDown,
                size: UiIconSize.sm,
                color: ui.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
