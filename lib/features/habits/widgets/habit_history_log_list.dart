import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/analytics/utils/heatmap.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/providers/habit_logs_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class HabitHistoryLogList extends ConsumerStatefulWidget {
  const HabitHistoryLogList({
    super.key,
    required this.templateId,
    this.unitAbbreviation,
  });

  final String templateId;
  final String? unitAbbreviation;

  @override
  ConsumerState<HabitHistoryLogList> createState() =>
      _HabitHistoryLogListState();
}

class _HabitHistoryLogListState extends ConsumerState<HabitHistoryLogList> {
  String? _deletingId;

  Future<void> _delete(String logId) async {
    if (_deletingId != null) {
      return;
    }
    setState(() => _deletingId = logId);
    try {
      await ref
          .read(habitLogsProvider(widget.templateId).notifier)
          .remove(logId);
    } on Object catch (error) {
      if (mounted && !isCancelled(error)) {
        UiToast.of(context)
            .push(text: apiErrorMessage(error, 'Failed to delete log'));
      }
    } finally {
      if (mounted) {
        setState(() => _deletingId = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final logs = ref.watch(habitLogsProvider(widget.templateId));
    final unit = widget.unitAbbreviation ?? '';
    return logs.when(
      loading: () => const UiSkeleton(height: 48),
      error: (error, _) => Text(
        apiErrorMessage(error, 'Failed to load logs'),
        style: uiTextStyle(
          context,
          fontSize: 12,
          lineHeight: 16,
          color: ui.danger,
        ),
      ),
      data: (items) {
        if (items.isEmpty) {
          return const SizedBox.shrink();
        }
        return Column(
          spacing: 6,
          children: [
            for (final log in items)
              _LogRow(
                log: log,
                unit: unit,
                deleting: _deletingId == log.id,
                disabled: _deletingId != null,
                onDelete: () => _delete(log.id),
              ),
          ],
        );
      },
    );
  }
}

class _LogRow extends StatelessWidget {
  const _LogRow({
    required this.log,
    required this.unit,
    required this.deleting,
    required this.disabled,
    required this.onDelete,
  });

  final HabitLogListItem log;
  final String unit;
  final bool deleting;
  final bool disabled;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final date = DateFormat('MMM d').format(parseDateKey(log.date));
    return UiCard(
      size: UiCardSize.sm,
      child: Row(
        children: [
          SizedBox(
            width: 56,
            child: Text(
              date,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.textMuted,
              ),
            ),
          ),
          Text(
            unit.isEmpty
                ? formatAmount(log.value)
                : '${formatAmount(log.value)} $unit',
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.text,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (log.logNote != null && log.logNote!.isNotEmpty) ...[
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                log.logNote!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.textMuted,
                ),
              ),
            ),
          ] else
            const Spacer(),
          UiButton(
            iconOnly: true,
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.xs,
            loading: deleting,
            leftIcon: const FaIcon(FontAwesomeIcons.trash, size: 10),
            onPressed: disabled ? null : onDelete,
            semanticLabel: 'Delete log',
          ),
        ],
      ),
    );
  }
}
