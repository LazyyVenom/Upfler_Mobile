import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/providers/avatar_providers.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_loadout.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_studio_sheet.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

final class AvatarProfilePicker extends ConsumerWidget {
  const AvatarProfilePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final username = ref.watch(currentUsernameProvider);
    final me = ref.watch(avatarMeProvider).value;
    final config = me == null ? null : pixelConfigFromLoadout(me.loadout);
    final svg = me?.svgData ?? '';

    return Container(
      padding: const EdgeInsets.all(UiSpace.s5),
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border),
      ),
      child: Row(
        children: [
          UiPressable(
            onTap: () => showAvatarStudio(context),
            builder: (context, pressed) => Stack(
              clipBehavior: Clip.none,
              children: [
                UserAvatar(
                  src: svg.isEmpty ? null : svg,
                  username: username,
                  config: config,
                  size: 72,
                ),
                Positioned(
                  right: -4,
                  bottom: -4,
                  child: Container(
                    width: 26,
                    height: 26,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ui.surface,
                      shape: BoxShape.circle,
                      border: Border.all(color: ui.border),
                    ),
                    child: FaIcon(
                      FontAwesomeIcons.pencil,
                      size: UiIconSize.xs,
                      color: ui.text,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: UiSpace.s4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UiText(
                  'Custom Pixel Avatar',
                  size: UiTextSize.sm,
                  weight: UiWeight.semibold,
                  color: ui.textHeading,
                ),
                const SizedBox(height: UiSpace.s1),
                UiText(
                  'Design your unique pixel avatar with custom hairstyles, colors, accessories, and backdrops.',
                  size: UiTextSize.xs,
                  leading: UiLeading.relaxed,
                  color: ui.textMuted,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
