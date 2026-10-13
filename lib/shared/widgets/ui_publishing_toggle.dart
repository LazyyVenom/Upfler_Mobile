import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/models/publishing_type.dart';
import 'ui_tabs.dart';

const _options = [
  PublishingType.public,
  PublishingType.friends,
  PublishingType.private,
];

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
    return UiTabs(
      compact: true,
      selectedIndex: _options.indexOf(value),
      onChanged: (index) => onChanged(_options[index]),
      tabs: const [
        UiTab(label: 'Public', icon: _Icon(FontAwesomeIcons.earthAmericas)),
        UiTab(label: 'Friends', icon: _Icon(FontAwesomeIcons.userGroup)),
        UiTab(label: 'Private', icon: _Icon(FontAwesomeIcons.lock)),
      ],
    );
  }
}

class _Icon extends StatelessWidget {
  const _Icon(this.icon);

  final FaIconData icon;

  @override
  Widget build(BuildContext context) {
    return FaIcon(icon, size: 10);
  }
}
