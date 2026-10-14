import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
      ),
      child: Row(
        spacing: 12,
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
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: ui.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: pressed ? ui.borderBold : ui.border,
                  ),
                ),
                child: Text(
                  'Share your progress, learnings, or milestone...',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: pressed ? ui.text : ui.textMuted,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
