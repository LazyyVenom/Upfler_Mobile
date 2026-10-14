import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_button.dart';

enum UiFollowButtonSize { xs, sm, md }

const double _minWidth = 80;

class UiFollowButton extends StatefulWidget {
  const UiFollowButton({
    super.key,
    required this.isFollowing,
    this.followsYou = false,
    this.onToggle,
    this.size = UiFollowButtonSize.sm,
  });

  final bool isFollowing;
  final bool followsYou;
  final Future<void> Function()? onToggle;
  final UiFollowButtonSize size;

  @override
  State<UiFollowButton> createState() => _UiFollowButtonState();
}

class _UiFollowButtonState extends State<UiFollowButton> {
  bool _loading = false;

  Future<void> _handleTap() async {
    if (_loading || widget.onToggle == null) {
      return;
    }
    setState(() => _loading = true);
    try {
      await widget.onToggle!();
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final size = widget.size == UiFollowButtonSize.md
        ? UiButtonSize.md
        : UiButtonSize.xs;
    final following = widget.isFollowing;

    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: _minWidth),
      child: IntrinsicWidth(
        child: UiButton(
          label: following
              ? 'Following'
              : widget.followsYou
              ? 'Follow Back'
              : 'Follow',
          variant: following
              ? UiButtonVariant.outline
              : UiButtonVariant.secondary,
          size: size,
          loading: _loading,
          fullWidth: true,
          foregroundColor: following ? ui.textMuted : ui.text,
          leftIcon: FaIcon(
            following ? FontAwesomeIcons.userCheck : FontAwesomeIcons.userPlus,
            size: UiIconSize.sm,
            color: ui.accent,
          ),
          onPressed: widget.onToggle == null ? null : _handleTap,
        ),
      ),
    );
  }
}
