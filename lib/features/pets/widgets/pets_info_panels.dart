import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PetsInfoPanels extends StatelessWidget {
  const PetsInfoPanels({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: UiSpace.s4,
      children: [
        UiSectionCard(
          heading: 'Treats & Food Stash'.toUpperCase(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s2,
            children: [
              _InfoRow(
                icon: FontAwesomeIcons.circleCheck,
                iconColor: ui.success,
                title: 'Complete Tasks',
                subtitle: '+1 Treat & +15 Pet XP per task',
              ),
              _InfoRow(
                icon: FontAwesomeIcons.arrowTrendUp,
                iconColor: ui.accent,
                title: 'Log Daily Habits',
                subtitle: '+2 Treats & +25 Pet XP per habit',
              ),
              _InfoRow(
                icon: FontAwesomeIcons.stopwatch,
                iconColor: ui.accent,
                title: 'Finish Focus Sessions',
                subtitle: '+2 Treats & +25 Pet XP per session',
              ),
            ],
          ),
        ),
        UiSectionCard(
          heading: 'Evolution Stages'.toUpperCase(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s2,
            children: [
              _InfoRow(
                icon: FontAwesomeIcons.egg,
                iconColor: ui.accent,
                title: 'Baby Form',
                subtitle: 'Cute hatchling/pup with basic bonding wiggles.',
                trailing: 'Lvl 1 – 9',
              ),
              _InfoRow(
                icon: FontAwesomeIcons.shieldHalved,
                iconColor: ui.info,
                title: 'Companion Form',
                subtitle: 'Full-grown adult sprite.',
                trailing: 'Lvl 10 – 24',
              ),
              _InfoRow(
                icon: FontAwesomeIcons.crown,
                iconColor: ui.accent,
                title: 'Awakened Form',
                subtitle: 'Celestial aura and particle halos.',
                trailing: 'Lvl 25+',
              ),
            ],
          ),
        ),
        UiSectionCard(
          heading: 'Attribute Care System'.toUpperCase(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s2,
            children: [
              _CareRow(
                icon: FontAwesomeIcons.heart,
                iconColor: ui.danger,
                title: 'Bond',
                detail: 'Daily Petting & Visits',
              ),
              _CareRow(
                icon: FontAwesomeIcons.drumstickBite,
                iconColor: ui.warning,
                title: 'Vitality',
                detail: 'Daily Food & Feeding',
              ),
              _CareRow(
                icon: FontAwesomeIcons.brain,
                iconColor: ui.info,
                title: 'Wisdom',
                detail: 'Completed Tasks',
              ),
              _CareRow(
                icon: FontAwesomeIcons.wandSparkles,
                iconColor: ui.accent,
                title: 'Spirit',
                detail: 'Habits & Focus Sessions',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final FaIconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FaIcon(icon, size: UiIconSize.sm, color: iconColor),
        const SizedBox(width: UiSpace.s2_5),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: UiText(
                      title,
                      size: UiTextSize.s11,
                      weight: UiWeight.bold,
                      color: ui.text,
                    ),
                  ),
                  if (trailing != null)
                    UiText(
                      trailing!,
                      size: UiTextSize.s9,
                      weight: UiWeight.semibold,
                      color: ui.textMuted,
                    ),
                ],
              ),
              UiText(subtitle, size: UiTextSize.s10, color: ui.textMuted),
            ],
          ),
        ),
      ],
    );
  }
}

class _CareRow extends StatelessWidget {
  const _CareRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.detail,
  });

  final FaIconData icon;
  final Color iconColor;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      children: [
        FaIcon(icon, size: UiIconSize.sm, color: iconColor),
        const SizedBox(width: UiSpace.s2_5),
        Expanded(
          child: UiText(
            title,
            size: UiTextSize.xs,
            weight: UiWeight.semibold,
            color: ui.text,
          ),
        ),
        UiText(detail, size: UiTextSize.s10, color: ui.textMuted),
      ],
    );
  }
}
