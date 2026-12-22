import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_accent_picker.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_theme_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class AppearanceSection extends ConsumerWidget {
  const AppearanceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(themeControllerProvider);
    return UiSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s4,
        children: [
          _SettingRow(
            title: 'Color Mode',
            control: UiThemeToggle(
              onChanged: (mode) =>
                  _saveThemeMode(context, ref, mode, previous: settings.mode),
            ),
          ),
          _SettingRow(
            title: 'Accent Color',
            control: UiAccentPicker(
              onChanged: (accent) =>
                  _saveAccent(context, ref, accent, previous: settings.accent),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveThemeMode(
    BuildContext context,
    WidgetRef ref,
    ThemeMode mode, {
    required ThemeMode previous,
  }) async {
    try {
      await ref
          .read(youActionsProvider)
          .persistThemeMode(mode, previous: previous);
    } on Object {
      if (context.mounted) {
        UiToast.of(context).push(text: 'Could not save theme');
      }
    }
  }

  Future<void> _saveAccent(
    BuildContext context,
    WidgetRef ref,
    AccentId accent, {
    required AccentId previous,
  }) async {
    try {
      await ref
          .read(youActionsProvider)
          .persistAccent(accent, previous: previous);
    } on Object {
      if (context.mounted) {
        UiToast.of(context).push(text: 'Could not save accent color');
      }
    }
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({required this.title, required this.control});

  final String title;
  final Widget control;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      spacing: UiSpace.s3,
      children: [
        Expanded(
          child: UiText(
            title,
            size: UiTextSize.sm,
            weight: UiWeight.semibold,
            color: ui.text,
          ),
        ),
        control,
      ],
    );
  }
}
