import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/models/publishing_type.dart';
import '../theme/ui.dart';

class UiPublishingBadge extends StatelessWidget {
  const UiPublishingBadge({super.key, required this.type, this.muted = false});

  final PublishingType? type;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final current = type;
    if (current == null) {
      return const SizedBox.shrink();
    }
    if (muted) {
      return _muted(current, ui);
    }
    if (current == PublishingType.public) {
      return const SizedBox.shrink();
    }
    final isFriends = current == PublishingType.friends;
    final color = isFriends ? ui.info : ui.warning;
    return Tooltip(
      message: isFriends
          ? 'Only shared with friends'
          : 'Private (only visible to you)',
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: UiBorder.width,
          ),
          borderRadius: UiRadius.brMd,
        ),
        child: Padding(
          padding: const EdgeInsets.all(UiSpace.s1),
          child: FaIcon(
            isFriends ? FontAwesomeIcons.userGroup : FontAwesomeIcons.lock,
            size: UiIconSize.compact,
            color: color,
          ),
        ),
      ),
    );
  }

  static Widget _muted(PublishingType type, UiColors ui) {
    final (icon, label) = switch (type) {
      PublishingType.public => (FontAwesomeIcons.earthAmericas, 'Public'),
      PublishingType.friends => (FontAwesomeIcons.userGroup, 'Friends'),
      PublishingType.private => (FontAwesomeIcons.lock, 'Private'),
    };
    return Tooltip(
      message: label,
      child: Padding(
        padding: const EdgeInsets.all(UiSpace.s1),
        child: FaIcon(icon, size: UiIconSize.compact, color: ui.textMuted),
      ),
    );
  }
}
