import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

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
      spacing: 20,
      children: [
        Text(
          'Every $_jarCapacity completed tasks seals a new jar into your collection.',
          style: TextStyle(fontSize: 12, color: ui.textMuted),
        ),
        Row(
          spacing: 12,
          children: [
            Expanded(
              child: _StatBox(
                label: 'Sealed Jars',
                value: '$completedJars ${completedJars == 1 ? 'Jar' : 'Jars'}',
                valueColor: ui.accent,
              ),
            ),
            Expanded(
              child: _StatBox(
                label: 'Total Tasks',
                value:
                    '${formatAmount(totalCompleted, maxFractionDigits: 0)} Tasks',
                valueColor: ui.text,
              ),
            ),
          ],
        ),
        Text(
          'COLLECTED JARS',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            color: ui.textMuted,
          ),
        ),
        if (completedJars == 0)
          DecoratedBox(
            decoration: BoxDecoration(
              color: ui.surfaceInset,
              border: Border.all(color: ui.border),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                spacing: 8,
                children: [
                  FaIcon(
                    FontAwesomeIcons.boxArchive,
                    size: 20,
                    color: ui.textMuted,
                  ),
                  Text(
                    'Your collection is waiting for its first sealed jar! Complete $_jarCapacity tasks to seal Jar #1.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: ui.textMuted),
                  ),
                ],
              ),
            ),
          )
        else
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (var jar = 1; jar <= completedJars; jar++)
                _CollectedJar(number: jar),
            ],
          ),
        Align(
          alignment: Alignment.centerRight,
          child: UiButton(
            label: 'Close',
            variant: UiButtonVariant.outline,
            size: UiButtonSize.sm,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.surface,
        border: Border.all(color: ui.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2,
          children: [
            Text(label, style: TextStyle(fontSize: 11, color: ui.textMuted)),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: valueColor,
              ),
            ),
          ],
        ),
      ),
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
      width: 96,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surface,
          border: Border.all(color: ui.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            spacing: 8,
            children: [
              Container(
                width: 52,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ui.accent.withValues(alpha: 0.2),
                  border: Border.all(color: ui.accent.withValues(alpha: 0.4)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '/$_jarCapacity',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: ui.text,
                  ),
                ),
              ),
              Text(
                'Jar #$number',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: ui.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
