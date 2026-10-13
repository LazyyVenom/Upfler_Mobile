import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/providers/habit_logs_provider.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
      await ref.read(myHabitsProvider.notifier).removeLog(logId);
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
    final logs = ref.watch(
      habitLogsForDayProvider((
        templateId: widget.templateId,
        date: widget.date,
      )),
    );

    if (_error != null) {
      return _Message(text: _error!, color: ui.danger);
    }
    return logs.when(
      loading: () => const SizedBox.shrink(),
      error: (error, _) => _Message(
        text: apiErrorMessage(error, 'Failed to load logs'),
        color: ui.danger,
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
                key: ValueKey(log.id),
                log: log,
                unitAbbreviation: widget.unitAbbreviation,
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
    super.key,
    required this.log,
    required this.unitAbbreviation,
    required this.deleting,
    required this.disabled,
    required this.onDelete,
  });

  final HabitLogListItem log;
  final String? unitAbbreviation;
  final bool deleting;
  final bool disabled;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final note = log.logNote;
    return UiCard(
      size: UiCardSize.sm,
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Row(
              spacing: 12,
              children: [
                SizedBox(
                  width: 56,
                  child: Text(
                    DateFormat.MMMd().format(DateTime.parse(log.date)),
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.textMuted,
                    ),
                  ),
                ),
                Text(
                  '${formatAmount(log.value)} ${unitAbbreviation ?? ''}'.trim(),
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (note != null && note.isNotEmpty)
                  Expanded(
                    child: Text(
                      note,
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
              ],
            ),
          ),
          Semantics(
            button: true,
            label: 'Delete log',
            child: InkWell(
              onTap: disabled || deleting ? null : onDelete,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: FaIcon(
                  FontAwesomeIcons.trashCan,
                  size: 12,
                  color: ui.textMuted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: uiTextStyle(context, fontSize: 12, lineHeight: 16, color: color),
    );
  }
}
