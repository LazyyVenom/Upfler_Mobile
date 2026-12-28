import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/shared/widgets/ui_divider.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/providers/habit_logs_provider.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_row.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';

class HabitLogList extends ConsumerStatefulWidget {
  const HabitLogList({
    super.key,
    required this.templateId,
    required this.unitAbbreviation,
    required this.date,
  });

  final String templateId;
  final String? unitAbbreviation;
  final String date;

  @override
  ConsumerState<HabitLogList> createState() => _HabitLogListState();
}

class _HabitLogListState extends ConsumerState<HabitLogList> {
  String? _deletingId;
  String? _error;

  Future<void> _delete(String logId) async {
    if (_deletingId != null) {
      return;
    }
    setState(() {
      _deletingId = logId;
      _error = null;
    });
    try {
      await ref
          .read(myHabitsProvider.notifier)
          .removeLog(logId, templateId: widget.templateId);
    } on Object catch (error) {
      if (!mounted || isCancelled(error)) {
        return;
      }
      setState(() => _error = apiErrorMessage(error, 'Failed to delete log'));
    } finally {
      if (mounted) {
        setState(() => _deletingId = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final provider = habitLogsForDayProvider((
      templateId: widget.templateId,
      date: widget.date,
    ));
    final logs = ref.watch(provider);

    if (_error != null) {
      return UiEmptyState(
        message: _error!,
        messageColor: ui.danger,
        variant: UiEmptyStateVariant.compact,
      );
    }
    return logs.when(
      loading: () => const SizedBox.shrink(),
      error: (error, _) => UiFailureInline(
        error: error,
        onRetry: () => ref.invalidate(provider),
      ),
      data: (items) {
        if (items.isEmpty) {
          return const SizedBox.shrink();
        }
        return Column(
          children: [
            for (final (index, log) in items.indexed) ...[
              if (index > 0) const UiDivider(),
              HabitLogRow(
                key: ValueKey(log.id),
                log: log,
                unit: widget.unitAbbreviation ?? '',
                deleting: _deletingId == log.id,
                disabled: _deletingId != null,
                onDelete: () => _delete(log.id),
              ),
            ],
          ],
        );
      },
    );
  }
}
