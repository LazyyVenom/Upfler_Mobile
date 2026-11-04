import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PersonRow extends StatelessWidget {
  const PersonRow({
    super.key,
    required this.username,
    required this.name,
    required this.avatarUrl,
    this.trailing,
  });

  final String username;
  final String name;
  final String? avatarUrl;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UiSpace.s2_5,
        vertical: UiSpace.s2,
      ),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border),
      ),
      child: Row(
        spacing: UiSpace.s2_5,
        children: [
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => context.push(tabPath(context, 'users/$username')),
              child: Row(
                spacing: UiSpace.s2_5,
                children: [
                  UserAvatar(
                    src: avatarUrl,
                    name: name,
                    username: username,
                    size: 36,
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
                        ),
                        UiText(
                          '@$username',
                          size: UiTextSize.xs,
                          color: ui.textMuted,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
