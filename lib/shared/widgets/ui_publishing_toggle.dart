import 'package:flutter/material.dart';

import '../../core/models/publishing_type.dart';
import 'ui_visibility_toggle.dart';

class UiPublishingToggle extends StatelessWidget {
  const UiPublishingToggle({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final PublishingType value;
  final ValueChanged<PublishingType> onChanged;

  @override
  Widget build(BuildContext context) {
    return UiVisibilityToggle(value: value, onChanged: onChanged);
  }
}
