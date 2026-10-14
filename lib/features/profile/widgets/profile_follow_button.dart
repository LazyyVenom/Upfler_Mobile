import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

class ProfileFollowButton extends StatefulWidget {
  const ProfileFollowButton({
    super.key,
    required this.following,
    required this.onToggle,
    required this.failure,
    this.followsYou = false,
    this.size = UiButtonSize.sm,
  });

  final bool following;
  final bool followsYou;
  final Future<void> Function() onToggle;
  final String failure;
  final UiButtonSize size;

  @override
  State<ProfileFollowButton> createState() => _ProfileFollowButtonState();
}

class _ProfileFollowButtonState extends State<ProfileFollowButton> {
  bool _busy = false;

  Future<void> _toggle() async {
    setState(() => _busy = true);
    await runSocialAction(context, widget.onToggle, failure: widget.failure);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final following = widget.following;
    final label = following
        ? 'Following'
        : widget.followsYou
        ? 'Follow Back'
        : 'Follow';
    return UiButton(
      label: label,
      variant: following ? UiButtonVariant.outline : UiButtonVariant.secondary,
      size: widget.size,
      loading: _busy,
      leftIcon: FaIcon(
        following ? FontAwesomeIcons.userCheck : FontAwesomeIcons.userPlus,
        size: 11,
        color: ui.accent,
      ),
      onPressed: _toggle,
    );
  }
}
