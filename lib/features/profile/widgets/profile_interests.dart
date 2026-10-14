import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/profile/models/category.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class ProfileInterests extends StatelessWidget {
  const ProfileInterests({super.key, required this.interests});

  final List<Category> interests;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final interest in interests)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: ui.hover,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                Image.network(
                  interest.iconUrl,
                  width: 16,
                  height: 16,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
                Text(
                  interest.name,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: ui.textSecondary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
