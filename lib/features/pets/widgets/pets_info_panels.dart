import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class PetsInfoPanels extends StatelessWidget {
  const PetsInfoPanels({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        _PanelSection(
          heading: 'Treats & Food Stash',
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
        _PanelSection(
          heading: 'Evolution Stages',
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
        _PanelSection(
          heading: 'Attribute Care System',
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
      ],
    );
  }
}

class _PanelSection extends StatelessWidget {
  const _PanelSection({required this.heading, required this.children});

  final String heading;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Text(
          heading.toUpperCase(),
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textHeading,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.6,
          ),
        ),
        UiCard(
          size: UiCardSize.sm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: children,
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
        FaIcon(icon, size: 12, color: iconColor),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: uiTextStyle(
                        context,
                        fontSize: 11,
                        lineHeight: 16,
                        color: ui.text,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (trailing != null)
                    Text(
                      trailing!,
                      style: uiTextStyle(
                        context,
                        fontSize: 9,
                        lineHeight: 12,
                        color: ui.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
              Text(
                subtitle,
                style: uiTextStyle(
                  context,
                  fontSize: 10,
                  lineHeight: 14,
                  color: ui.textMuted,
                ),
              ),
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
        FaIcon(icon, size: 12, color: iconColor),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.text,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Text(
          detail,
          style: uiTextStyle(
            context,
            fontSize: 10,
            lineHeight: 14,
            color: ui.textMuted,
          ),
        ),
      ],
    );
  }
}
