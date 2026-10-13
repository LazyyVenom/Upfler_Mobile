import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/social/models/publishing_type.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

class PublishingTypeBadge extends StatelessWidget {
  const PublishingTypeBadge({super.key, required this.type});

  final PublishingType type;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final (icon, label, color) = switch (type) {
      PublishingType.public => (null, '', ui.text),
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
    };
    if (icon == null) return const SizedBox.shrink();
    return Tooltip(
      message: label,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: FaIcon(icon, size: 11, color: color),
      ),
    );
  }
}
