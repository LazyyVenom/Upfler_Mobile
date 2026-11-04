import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_pressable.dart';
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
    final route = ModalRoute.of(context);
    final showBack = route is PageRoute && route.canPop;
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
            if (showBack)
              UiPressable(
                onTap: () => Navigator.maybePop(context),
                builder: (context, pressed) => Semantics(
                  button: true,
                  label: 'Back',
                  child: SizedBox(
                    width: UiSpace.s8,
                    height: UiSpace.s8,
                    child: Center(
                      child: FaIcon(
                        FontAwesomeIcons.chevronLeft,
                        size: 18,
                        color: pressed ? ui.textMuted : ui.text,
                      ),
                    ),
                  ),
                ),
              ),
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
