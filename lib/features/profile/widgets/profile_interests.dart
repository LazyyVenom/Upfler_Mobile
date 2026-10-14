import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/profile/models/category.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class ProfileInterests extends StatelessWidget {
  const ProfileInterests({super.key, required this.interests});

  final List<Category> interests;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Wrap(
      spacing: UiSpace.s2,
      runSpacing: UiSpace.s2,
      children: [
        for (final interest in interests)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: UiSpace.s3,
              vertical: UiSpace.s1_5,
            ),
            decoration: BoxDecoration(
              color: ui.hover,
              borderRadius: UiRadius.brFull,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: UiSpace.s1_5,
              children: [
                Image.network(
                  interest.iconUrl,
                  width: UiIconSize.lg,
                  height: UiIconSize.lg,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
                UiText(
                  interest.name,
                  size: UiTextSize.sm,
                  color: ui.textSecondary,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
