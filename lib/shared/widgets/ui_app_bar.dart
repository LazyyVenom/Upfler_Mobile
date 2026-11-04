import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_pressable.dart';
import 'ui_text.dart';

class UiAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UiAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.actions = const [],
    this.large = false,
  });

  final String? title;
  final Widget? titleWidget;
  final List<Widget> actions;
  final bool large;

  static const double _barHeight = 52;
  static const double _largeTitleHeight = 48;

  @override
  Size get preferredSize =>
      Size.fromHeight(large ? _barHeight + _largeTitleHeight : _barHeight);

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final canPop = Navigator.canPop(context);
    final heading =
        titleWidget ??
        (title == null
            ? null
            : UiText(
                title!,
                size: large ? UiTextSize.xl2 : UiTextSize.base,
                weight: UiWeight.bold,
                color: ui.textHeading,
                maxLines: 1,
              ));
    return Material(
      color: ui.base,
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: _barHeight,
              child: Row(
                children: [
                  if (canPop)
                    UiPressable(
                      onTap: () => Navigator.maybePop(context),
                      builder: (context, pressed) => Semantics(
                        button: true,
                        label: 'Back',
                        child: SizedBox(
                          width: UiSpace.s12,
                          height: UiSpace.s12,
                          child: Center(
                            child: FaIcon(
                              FontAwesomeIcons.chevronLeft,
                              size: 18,
                              color: pressed ? ui.textMuted : ui.text,
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: UiSpace.s4),
                  Expanded(
                    child: large || heading == null
                        ? const SizedBox.shrink()
                        : Align(
                            alignment: Alignment.centerLeft,
                            child: heading,
                          ),
                  ),
                  ...actions,
                  const SizedBox(width: UiSpace.s1),
                ],
              ),
            ),
            if (large)
              SizedBox(
                height: _largeTitleHeight,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
                    child: heading,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
