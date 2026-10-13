import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/models/publishing_type.dart';
import '../theme/ui_colors.dart';

class UiPublishingBadge extends StatelessWidget {
  const UiPublishingBadge({super.key, required this.type});

  final PublishingType? type;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final current = type;
    if (current == null || current == PublishingType.public) {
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
          border: Border.all(color: color.withValues(alpha: 0.3)),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: FaIcon(
            isFriends ? FontAwesomeIcons.userGroup : FontAwesomeIcons.lock,
            size: 11,
            color: color,
          ),
        ),
      ),
    );
  }
}
