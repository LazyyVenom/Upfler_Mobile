import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class AddPost extends ConsumerWidget {
  const AddPost({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final UserMe? me = ref.watch(currentUserProvider);
    final name = [
      me?.firstName,
      me?.lastName,
    ].where((part) => part != null && part.isNotEmpty).join(' ');
    return Container(
      padding: const EdgeInsets.all(UiSpace.s3),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border),
      ),
      child: Row(
        spacing: UiSpace.s3,
        children: [
          UserAvatar(
            src: me?.avatarUrl,
            name: name,
            username: me?.username,
            size: 36,
          ),
          Expanded(
            child: UiPressable(
              onTap: () => showCreatePostSheet(context),
              builder: (context, pressed) => Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: UiSpace.s4,
                  vertical: UiSpace.s2_5,
                ),
                decoration: BoxDecoration(
                  color: ui.surface,
                  borderRadius: UiRadius.brXl,
                  border: Border.all(
                    color: pressed ? ui.borderBold : ui.border,
                  ),
                ),
                child: UiText(
                  'Share your progress, learnings, or milestone...',
                  size: UiTextSize.sm,
                  color: pressed ? ui.text : ui.textMuted,
                  maxLines: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
