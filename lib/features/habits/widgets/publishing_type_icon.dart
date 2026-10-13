import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

class PublishingTypeIcon extends StatelessWidget {
  const PublishingTypeIcon({super.key, required this.publishingType});

  final PublishingType? publishingType;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final (icon, tooltip, color) = switch (publishingType) {
      PublishingType.friends => (
        FontAwesomeIcons.userGroup,
        'Only shared with friends',
        ui.info,
      ),
      PublishingType.private => (
        FontAwesomeIcons.lock,
        'Private (only visible to you)',
        ui.warning,
      ),
      _ => (null, '', ui.text),
    };
    if (icon == null) {
      return const SizedBox.shrink();
    }
    return Tooltip(
      message: tooltip,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: color.withValues(alpha: 0.3)),
          color: color.withValues(alpha: 0.1),
        ),
        child: FaIcon(icon, size: 10, color: color),
      ),
    );
  }
}
