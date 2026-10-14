import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/providers/habit_logs_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_row.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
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
      loading: () => const UiSkeleton(height: UiSpace.s12),
      error: (error, _) => UiEmptyState(
        message: apiErrorMessage(error, 'Failed to load logs'),
        messageColor: ui.danger,
        variant: UiEmptyStateVariant.compact,
      ),
      data: (items) {
        if (items.isEmpty) {
          return const SizedBox.shrink();
        }
        return Column(
          spacing: UiSpace.s1_5,
          children: [
            for (final log in items)
              HabitLogRow(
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
