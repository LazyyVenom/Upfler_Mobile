import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_text.dart';

class UiPageHeader extends StatelessWidget {
  const UiPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.badge,
    this.actions = const <Widget>[],
  });

  final String title;
  final String? subtitle;
  final Widget? badge;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: ui.border, width: UiBorder.width),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: UiSpace.s3),
        child: Row(
          spacing: UiSpace.s3,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: UiSpace.s2,
                    children: [
                      Flexible(
                        child: UiText(
                          title,
                          size: UiTextSize.lg,
                          weight: UiWeight.bold,
                          color: ui.textHeading,
                          maxLines: 1,
                        ),
                      ),
                      ?badge,
                    ],
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: UiSpace.s0_5),
                      child: UiText(
                        subtitle!,
                        size: UiTextSize.sm,
                        color: ui.textMuted,
                      ),
                    ),
                ],
              ),
            ),
            if (actions.isNotEmpty)
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: UiSpace.s2,
                children: actions,
              ),
          ],
        ),
      ),
    );
  }
}
