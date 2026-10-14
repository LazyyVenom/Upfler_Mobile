import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';

class SocialProfilesSection extends StatelessWidget {
  const SocialProfilesSection({
    super.key,
    required this.githubController,
    required this.twitterController,
    required this.linkedinController,
    required this.websiteController,
  });

  final TextEditingController githubController;
  final TextEditingController twitterController;
  final TextEditingController linkedinController;
  final TextEditingController websiteController;

  @override
  Widget build(BuildContext context) {
    return UiSectionCard(
      icon: FontAwesomeIcons.globe,
      heading: 'Social Profiles & Links',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 480;
          final half = wide
              ? (constraints.maxWidth - UiSpace.s4) / 2
              : constraints.maxWidth;
          return Wrap(
            spacing: UiSpace.s4,
            runSpacing: UiSpace.s4,
            children: [
              SizedBox(
                width: half,
                child: UiInput(
                  controller: githubController,
                  label: 'GitHub Username',
                  hint: 'e.g. username',
                  prefix: const FaIcon(
                    FontAwesomeIcons.github,
                    size: UiIconSize.md,
                  ),
                ),
              ),
              SizedBox(
                width: half,
                child: UiInput(
                  controller: twitterController,
                  label: 'Twitter / X Handle',
                  hint: 'e.g. @username',
                  prefix: const FaIcon(
                    FontAwesomeIcons.xTwitter,
                    size: UiIconSize.md,
                  ),
                ),
              ),
              SizedBox(
                width: half,
                child: UiInput(
                  controller: linkedinController,
                  label: 'LinkedIn URL',
                  hint: 'https://linkedin.com/in/...',
                  prefix: const FaIcon(
                    FontAwesomeIcons.linkedinIn,
                    size: UiIconSize.md,
                  ),
                ),
              ),
              SizedBox(
                width: half,
                child: UiInput(
                  controller: websiteController,
                  label: 'Website / Portfolio',
                  hint: 'https://yourwebsite.com',
                  prefix: const FaIcon(
                    FontAwesomeIcons.globe,
                    size: UiIconSize.md,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
