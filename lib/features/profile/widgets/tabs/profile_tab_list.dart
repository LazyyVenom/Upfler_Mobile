import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

class ProfileTabList extends StatelessWidget {
  const ProfileTabList({super.key, required this.children, this.action});

  final List<Widget> children;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        UiSpace.s4,
        UiSpace.s4,
        UiSpace.s4,
        UiSpace.s6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s2,
        children: [
          if (action != null)
            Align(alignment: Alignment.centerRight, child: action),
          ...children,
        ],
      ),
    );
  }
}

class ProfileTabAction extends StatelessWidget {
  const ProfileTabAction({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return UiButton(
      label: label,
      variant: UiButtonVariant.outline,
      size: UiButtonSize.xs,
      leftIcon: FaIcon(
        FontAwesomeIcons.plus,
        size: UiIconSize.xs,
        color: context.ui.accent,
      ),
      onPressed: onTap,
    );
  }
}

class ProfileTabEmpty extends StatelessWidget {
  const ProfileTabEmpty({
    super.key,
    required this.message,
    this.icon,
    this.description,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final FaIconData? icon;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return UiEmptyState(
      message: message,
      description: description,
      icon: icon,
      actionLabel: actionLabel,
      actionIcon: onAction == null ? null : FontAwesomeIcons.plus,
      onAction: onAction,
    );
  }
}
