import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class YouSection extends StatelessWidget {
  const YouSection({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
    this.danger = false,
    this.trailing,
  });

  final FaIconData icon;
  final String title;
  final List<Widget> children;
  final bool danger;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final accent = danger ? ui.danger : ui.accent;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: danger ? ui.danger.withValues(alpha: 0.05) : ui.surfaceRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: danger ? ui.danger.withValues(alpha: 0.3) : ui.border,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: danger
                        ? ui.danger.withValues(alpha: 0.2)
                        : ui.border,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  spacing: 8,
                  children: [
                    FaIcon(icon, color: accent, size: 16),
                    Expanded(
                      child: Text(
                        title,
                        style: uiTextStyle(
                          context,
                          fontSize: 16,
                          lineHeight: 24,
                          color: danger ? ui.danger : ui.textHeading,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    ?trailing,
                  ],
                ),
              ),
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}
