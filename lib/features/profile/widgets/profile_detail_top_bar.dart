import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class ProfileDetailTopBar extends StatelessWidget {
  const ProfileDetailTopBar({
    super.key,
    required this.title,
    this.fallback = '/home',
  });

  final String title;
  final String fallback;

  void _back(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(fallback);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        spacing: 8,
        children: [
          UiPressable(
            onTap: () => _back(context),
            builder: (context, pressed) => Padding(
              padding: const EdgeInsets.all(10),
              child: FaIcon(
                FontAwesomeIcons.arrowLeft,
                size: 14,
                color: pressed ? ui.text : ui.textMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 16,
                lineHeight: 22,
                color: ui.textHeading,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
