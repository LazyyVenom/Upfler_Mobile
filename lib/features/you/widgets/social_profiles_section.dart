import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/you/widgets/you_section.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';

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
    return YouSection(
      icon: FontAwesomeIcons.globe,
      title: 'Social Profiles & Links',
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 480;
            final half = wide
                ? (constraints.maxWidth - 16) / 2
                : constraints.maxWidth;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                SizedBox(
                  width: half,
                  child: UiInput(
                    controller: githubController,
                    label: 'GitHub Username',
                    hint: 'e.g. username',
                    prefix: const FaIcon(FontAwesomeIcons.github, size: 14),
                  ),
                ),
                SizedBox(
                  width: half,
                  child: UiInput(
                    controller: twitterController,
                    label: 'Twitter / X Handle',
                    hint: 'e.g. @username',
                    prefix: const FaIcon(FontAwesomeIcons.xTwitter, size: 14),
                  ),
                ),
                SizedBox(
                  width: half,
                  child: UiInput(
                    controller: linkedinController,
                    label: 'LinkedIn URL',
                    hint: 'https://linkedin.com/in/...',
                    prefix: const FaIcon(FontAwesomeIcons.linkedinIn, size: 14),
                  ),
                ),
                SizedBox(
                  width: half,
                  child: UiInput(
                    controller: websiteController,
                    label: 'Website / Portfolio',
                    hint: 'https://yourwebsite.com',
                    prefix: const FaIcon(FontAwesomeIcons.globe, size: 14),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
