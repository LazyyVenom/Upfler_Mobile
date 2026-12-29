import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/near/models/near.dart';
import 'package:upfler_mobile/features/near/providers/near_providers.dart';
import 'package:upfler_mobile/features/near/widgets/near_setup_form.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

Future<void> showNearSettings(BuildContext context, NearSettings settings) =>
    showUiSheet<void>(
      context,
      title: 'Near you',
      builder: (_) => _NearSettings(settings: settings),
    );

class _NearSettings extends ConsumerStatefulWidget {
  const _NearSettings({required this.settings});

  final NearSettings settings;

  @override
  ConsumerState<_NearSettings> createState() => _NearSettingsState();
}

class _NearSettingsState extends ConsumerState<_NearSettings> {
  bool _turningOff = false;

  Future<void> _turnOff() async {
    setState(() => _turningOff = true);
    await runSocialAction(context, () async {
      await ref.read(nearSettingsProvider.notifier).turnOff();
      if (mounted) Navigator.of(context).pop();
    }, failure: 'Could not turn off');
    if (mounted) setState(() => _turningOff = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s3,
      children: [
        NearSetupForm(
          settings: widget.settings,
          submitLabel: 'Save',
          onSaved: () => Navigator.of(context).pop(),
        ),
        UiButton(
          label: 'Turn off',
          variant: UiButtonVariant.outline,
          fullWidth: true,
          loading: _turningOff,
          onPressed: _turningOff ? null : _turnOff,
        ),
      ],
    );
  }
}
