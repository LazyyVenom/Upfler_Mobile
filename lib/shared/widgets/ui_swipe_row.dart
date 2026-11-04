import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';

class UiSwipeRow extends StatelessWidget {
  const UiSwipeRow({
    super.key,
    required this.child,
    this.onComplete,
    this.onDelete,
  });

  final Widget child;
  final VoidCallback? onComplete;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    if (onComplete == null && onDelete == null) return child;
    final ui = context.ui;
    final direction = onComplete != null && onDelete != null
        ? DismissDirection.horizontal
        : onComplete != null
        ? DismissDirection.startToEnd
        : DismissDirection.endToStart;
    return Dismissible(
      key: ObjectKey(this),
      direction: direction,
      dismissThresholds: const {
        DismissDirection.startToEnd: 0.3,
        DismissDirection.endToStart: 0.3,
      },
      confirmDismiss: (dir) async {
        if (dir == DismissDirection.startToEnd) {
          onComplete?.call();
        } else {
          onDelete?.call();
        }
        return false;
      },
      background: _Backdrop(
        color: ui.success.withValues(alpha: 0.18),
        iconColor: ui.success,
        icon: FontAwesomeIcons.check,
        alignment: Alignment.centerLeft,
      ),
      secondaryBackground: _Backdrop(
        color: ui.danger.withValues(alpha: 0.18),
        iconColor: ui.danger,
        icon: FontAwesomeIcons.trash,
        alignment: Alignment.centerRight,
      ),
      child: child,
    );
  }
}

class _Backdrop extends StatelessWidget {
  const _Backdrop({
    required this.color,
    required this.iconColor,
    required this.icon,
    required this.alignment,
  });

  final Color color;
  final Color iconColor;
  final FaIconData icon;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: UiSpace.s5),
      child: FaIcon(icon, size: 18, color: iconColor),
    );
  }
}
