import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/you/widgets/accent_picker.dart';
import 'package:upfler_mobile/features/you/widgets/theme_mode_toggle.dart';
import 'package:upfler_mobile/features/you/widgets/you_section.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class AppearanceSection extends StatelessWidget {
  const AppearanceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return YouSection(
      icon: FontAwesomeIcons.palette,
      title: 'Appearance & Theme',
      children: [
        _SettingRow(
          title: 'Color Mode',
          subtitle: 'Toggle between light and dark UI themes',
          ui: ui,
          control: const ThemeModeToggle(),
        ),
        _SettingRow(
          title: 'Accent Color',
          subtitle: 'Choose your personal UI accent shade',
          ui: ui,
          control: const AccentPicker(),
        ),
      ],
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.title,
    required this.subtitle,
    required this.ui,
    required this.control,
  });

  final String title;
  final String subtitle;
  final UiColors ui;
  final Widget control;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: uiTextStyle(
                  context,
                  fontSize: 14,
                  lineHeight: 20,
                  color: ui.text,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subtitle,
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.textMuted,
                ),
              ),
            ],
          ),
        ),
        control,
      ],
    );
  }
}
