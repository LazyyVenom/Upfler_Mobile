import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/you/utils/social_links.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:upfler_mobile/features/profile/models/social_profile.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class ProfileSocialLinks extends StatelessWidget {
  const ProfileSocialLinks({super.key, required this.profiles});

  final List<SocialProfile> profiles;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: UiSpace.s2,
      runSpacing: UiSpace.s2,
      children: [
        for (final profile in profiles) _SocialLinkButton(profile: profile),
      ],
    );
  }
}

class _SocialLinkButton extends StatelessWidget {
  const _SocialLinkButton({required this.profile});

  final SocialProfile profile;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final (icon, label) = _platform(profile.platform);
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        label: label,
        child: UiPressable(
          onTap: () => _open(context, profile.url),
          builder: (context, pressed) => Container(
            width: UiSpace.s8,
            height: UiSpace.s8,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: ui.border),
              color: pressed ? ui.hover : null,
            ),
            child: FaIcon(
              icon,
              size: UiIconSize.md,
              color: pressed ? ui.text : ui.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  static (FaIconData, String) _platform(String platform) {
    return switch (platform.toLowerCase()) {
      'github' => (FontAwesomeIcons.github, 'GitHub'),
      'twitter' => (FontAwesomeIcons.xTwitter, 'Twitter / X'),
      'linkedin' => (FontAwesomeIcons.linkedinIn, 'LinkedIn'),
      'website' => (FontAwesomeIcons.globe, 'Website'),
      _ => (FontAwesomeIcons.star, platform),
    };
  }

  static Future<void> _open(BuildContext context, String url) async {
    final toast = UiToast.of(context);
    final uri = openableWebUri(url);
    try {
      final opened =
          uri != null &&
          await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened) toast.push(text: 'Could not open link');
    } catch (_) {
      toast.push(text: 'Could not open link');
    }
  }
}
