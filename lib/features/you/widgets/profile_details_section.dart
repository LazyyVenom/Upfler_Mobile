import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/you/data/country_names.dart';
import 'package:upfler_mobile/features/you/utils/timezone_options.dart';
import 'package:upfler_mobile/features/you/widgets/searchable_picker_field.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

final _countryOptions = [
  const PickerOption(value: '', label: 'Not set'),
  ...(countryNames.entries.toList()..sort((a, b) => a.value.compareTo(b.value)))
      .map((entry) => PickerOption(value: entry.key, label: entry.value)),
];

final _timezonePickerOptions = [
  for (final zone in timezoneOptions())
    PickerOption(value: zone.id, label: zone.label),
];

List<PickerOption> _timezonePickerOptionsFor(String current) {
  if (current.isEmpty ||
      _timezonePickerOptions.any((option) => option.value == current)) {
    return _timezonePickerOptions;
  }
  return [
    PickerOption(value: current, label: current),
    ..._timezonePickerOptions,
  ];
}

class ProfileDetailsSection extends StatelessWidget {
  const ProfileDetailsSection({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.usernameController,
    required this.bioController,
    required this.countryCode,
    required this.onCountryChanged,
    required this.timezone,
    required this.onTimezoneChanged,
    required this.usernameChanged,
    required this.usernameError,
    required this.usernameAvailable,
    required this.onUsernameChanged,
  });

  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController usernameController;
  final TextEditingController bioController;
  final String countryCode;
  final ValueChanged<String> onCountryChanged;
  final String timezone;
  final ValueChanged<String> onTimezoneChanged;
  final bool usernameChanged;
  final String? usernameError;
  final bool? usernameAvailable;
  final VoidCallback onUsernameChanged;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final usernameHint =
        usernameError ??
        (usernameChanged && usernameAvailable == false
            ? 'Username is taken'
            : null);
    return UiSectionCard(
      icon: FontAwesomeIcons.user,
      heading: 'Public Profile Details',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s4,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 480;
              final half = wide
                  ? (constraints.maxWidth - UiSpace.s4) / 2
                  : constraints.maxWidth;
              return Wrap(
                spacing: UiSpace.s4,
                runSpacing: UiSpace.s4,
                children: [
                  SizedBox(
                    width: half,
                    child: UiInput(
                      controller: firstNameController,
                      label: 'First Name',
                      maxLength: 50,
                    ),
                  ),
                  SizedBox(
                    width: half,
                    child: UiInput(
                      controller: lastNameController,
                      label: 'Last Name',
                      maxLength: 50,
                    ),
                  ),
                  SizedBox(
                    width: half,
                    child: UiInput(
                      controller: usernameController,
                      label: 'Username',
                      prefix: UiText(
                        '@',
                        size: UiTextSize.sm,
                        color: ui.textMuted,
                      ),
                      maxLength: 25,
                      errorText: usernameHint,
                      onChanged: (_) => onUsernameChanged(),
                    ),
                  ),
                  if (usernameChanged &&
                      usernameError == null &&
                      usernameAvailable == true)
                    SizedBox(
                      width: half,
                      child: UiText(
                        'Available',
                        size: UiTextSize.xs,
                        color: ui.success,
                      ),
                    ),
                  SizedBox(
                    width: half,
                    child: SearchablePickerField(
                      label: 'Country',
                      options: _countryOptions,
                      value: countryCode,
                      onChanged: onCountryChanged,
                    ),
                  ),
                  SizedBox(
                    width: half,
                    child: SearchablePickerField(
                      label: 'Timezone',
                      options: _timezonePickerOptionsFor(timezone),
                      value: timezone,
                      onChanged: onTimezoneChanged,
                    ),
                  ),
                ],
              );
            },
          ),
          UiInput(
            controller: bioController,
            label: 'Bio & Headline',
            hint: 'Tell the community about your core habits, interests, or what you are currently building...',
            maxLength: 500,
            minLines: 3,
            maxLines: 5,
          ),
        ],
      ),
    );
  }
}
