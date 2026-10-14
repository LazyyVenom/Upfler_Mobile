import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/you/data/country_names.dart';
import 'package:upfler_mobile/features/you/utils/timezone_options.dart';
import 'package:upfler_mobile/features/you/widgets/searchable_picker_field.dart';
import 'package:upfler_mobile/features/you/widgets/you_section.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

final _countryOptions = [
  const PickerOption(value: '', label: 'Not set'),
  ...(countryNames.entries.toList()..sort((a, b) => a.value.compareTo(b.value)))
      .map((entry) => PickerOption(value: entry.key, label: entry.value)),
];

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
    return YouSection(
      icon: FontAwesomeIcons.user,
      title: 'Public Profile Details',
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 480;
            final half = wide
                ? (constraints.maxWidth - 16) / 2
                : constraints.maxWidth;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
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
                    prefix: Text(
                      '@',
                      style: uiTextStyle(
                        context,
                        fontSize: 14,
                        lineHeight: 20,
                        color: ui.textMuted,
                      ),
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
                    child: Text(
                      'Available',
                      style: uiTextStyle(
                        context,
                        fontSize: 12,
                        lineHeight: 16,
                        color: ui.success,
                      ),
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
                    options: [
                      for (final zone in timeZoneOptions(timezone))
                        PickerOption(value: zone, label: zone),
                    ],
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
    );
  }
}
