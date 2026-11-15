import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const double personAvatarSize = 44;
const double personRowHeight = 64;
const double _gap = UiSpace.s3;

class PersonRow extends StatelessWidget {
  const PersonRow({
    super.key,
    required this.username,
    required this.name,
    required this.avatarUrl,
    this.trailing,
    this.onTap,
  });

  final String username;
  final String name;
  final String? avatarUrl;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiPressable(
      onTap: onTap ?? () => context.push(tabPath(context, 'users/$username')),
      builder: (context, pressed) => Container(
        constraints: const BoxConstraints(minHeight: personRowHeight),
        padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
        color: pressed ? ui.surfaceOverlay : Colors.transparent,
        child: Row(
          spacing: _gap,
          children: [
            UserAvatar(
              src: avatarUrl,
              name: name,
              username: username,
              size: personAvatarSize,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UiText(
                    name.isEmpty ? '@$username' : name,
                    size: UiTextSize.sm,
                    weight: UiWeight.semibold,
                    color: ui.textHeading,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (name.isNotEmpty)
                    UiText(
                      '@$username',
                      size: UiTextSize.xs,
                      color: ui.textMuted,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

class PersonRowDivider extends StatelessWidget {
  const PersonRowDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: UiBorder.width,
      margin: const EdgeInsets.only(left: UiSpace.s4 + personAvatarSize + _gap),
      color: context.ui.border,
    );
  }
}

class PersonList extends StatelessWidget {
  const PersonList({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const PersonRowDivider(),
          children[i],
        ],
      ],
    );
  }
}

class PersonRowSkeleton extends StatelessWidget {
  const PersonRowSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: personRowHeight,
      padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
      child: const Row(
        spacing: _gap,
        children: [
          UiSkeleton(
            width: personAvatarSize,
            height: personAvatarSize,
            radius: personAvatarSize / 2,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: UiSpace.s1_5,
              children: [
                UiSkeleton(width: 120, height: 12),
                UiSkeleton(width: 80, height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PersonListSkeleton extends StatelessWidget {
  const PersonListSkeleton({super.key, this.rows = 6});

  final int rows;

  @override
  Widget build(BuildContext context) {
    return PersonList(
      children: [for (var i = 0; i < rows; i++) const PersonRowSkeleton()],
    );
  }
}
