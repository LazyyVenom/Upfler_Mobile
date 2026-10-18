import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const _jarCapacity = 50;

Future<void> showTaskJarCollection(
  BuildContext context, {
  required int completedJars,
  required int totalCompleted,
}) {
  return showUiSheet<void>(
    context,
    title: 'Jar Collection',
    builder: (sheetContext) => _JarCollection(
      completedJars: completedJars,
      totalCompleted: totalCompleted,
    ),
  );
}

class _JarCollection extends StatelessWidget {
  const _JarCollection({
    required this.completedJars,
    required this.totalCompleted,
  });

  final int completedJars;
  final int totalCompleted;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s5,
      children: [
        UiText(
          'Every $_jarCapacity completed tasks seals a new jar into your collection.',
          size: UiTextSize.xs,
          color: ui.textMuted,
        ),
        Row(
          spacing: UiSpace.s3,
          children: [
            Expanded(
              child: UiStatTile(
                label: 'Sealed Jars',
                value: '$completedJars ${completedJars == 1 ? 'Jar' : 'Jars'}',
                valueColor: ui.accent,
                valueSize: UiTextSize.lg,
              ),
            ),
            Expanded(
              child: UiStatTile(
                label: 'Total Tasks',
                value:
                    '${formatAmount(totalCompleted, maxFractionDigits: 0)} Tasks',
                valueColor: ui.text,
                valueSize: UiTextSize.lg,
              ),
            ),
          ],
        ),
        UiText(
          'COLLECTED JARS',
          size: UiTextSize.s11,
          weight: UiWeight.semibold,
          tracking: UiTracking.wider,
          color: ui.textMuted,
        ),
        if (completedJars == 0)
          DecoratedBox(
            decoration: BoxDecoration(
              color: ui.surfaceInset,
              border: Border.all(color: ui.border),
              borderRadius: UiRadius.brXl2,
            ),
            child: Padding(
              padding: const EdgeInsets.all(UiSpace.s6),
              child: Column(
                spacing: UiSpace.s2,
                children: [
                  FaIcon(
                    FontAwesomeIcons.boxArchive,
                    size: UiIconSize.xl,
                    color: ui.textMuted,
                  ),
                  UiText(
                    'Your collection is waiting for its first sealed jar! Complete $_jarCapacity tasks to seal Jar #1.',
                    size: UiTextSize.xs,
                    color: ui.textMuted,
                    align: TextAlign.center,
                  ),
                ],
              ),
            ),
          )
        else
          Wrap(
            spacing: UiSpace.s3,
            runSpacing: UiSpace.s3,
            children: [
              for (var jar = 1; jar <= completedJars; jar++)
                _CollectedJar(number: jar),
            ],
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: ui.border)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: UiSpace.s2),
            child: Align(
              alignment: Alignment.centerRight,
              child: UiButton(
                label: 'Close',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.md,
                textSize: UiTextSize.xs,
                radius: UiRadius.xl,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CollectedJar extends StatelessWidget {
  const _CollectedJar({required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return SizedBox(
      width: UiSpace.s24,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surface,
          border: Border.all(color: ui.border),
          borderRadius: UiRadius.brXl2,
        ),
        child: Padding(
          padding: const EdgeInsets.all(UiSpace.s3),
          child: Column(
            spacing: UiSpace.s2,
            children: [
              Container(
                width: 52,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ui.accent.withValues(alpha: 0.2),
                  border: Border.all(color: ui.accent.withValues(alpha: 0.4)),
                  borderRadius: UiRadius.brLg,
                ),
                child: const UiText(
                  '/$_jarCapacity',
                  size: UiTextSize.s11,
                  weight: UiWeight.semibold,
                ),
              ),
              UiText(
                'Jar #$number',
                size: UiTextSize.xs,
                weight: UiWeight.bold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
