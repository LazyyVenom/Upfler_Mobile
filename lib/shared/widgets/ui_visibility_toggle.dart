import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/models/publishing_type.dart';
import '../theme/ui.dart';
import 'ui_segmented_toggle.dart';

class UiVisibilityToggle extends StatelessWidget {
  const UiVisibilityToggle({
    super.key,
    required this.value,
    this.onChanged,
    this.expand = true,
  });

  final PublishingType value;
  final ValueChanged<PublishingType>? onChanged;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return UiSegmentedToggle<PublishingType>(
      size: UiSegmentedSize.sm,
      expand: expand,
      activeValue: value,
      onChanged: onChanged,
      options: const [
        UiSegmentedOption(
          value: PublishingType.public,
          label: 'Public',
          icon: FaIcon(FontAwesomeIcons.earthAmericas, size: UiIconSize.xs),
        ),
        UiSegmentedOption(
          value: PublishingType.friends,
          label: 'Friends',
          icon: FaIcon(FontAwesomeIcons.userGroup, size: UiIconSize.xs),
        ),
        UiSegmentedOption(
          value: PublishingType.private,
          label: 'Private',
          icon: FaIcon(FontAwesomeIcons.lock, size: UiIconSize.xs),
        ),
      ],
    );
  }
}
