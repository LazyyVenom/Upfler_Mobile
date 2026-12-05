import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/moderation/data/moderation_repository.dart';
import 'package:upfler_mobile/features/moderation/models/report_reason.dart';
import 'package:upfler_mobile/features/moderation/models/report_target.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_chip.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class ReportSheet extends ConsumerStatefulWidget {
  const ReportSheet({super.key, required this.target});

  final ReportTarget target;

  @override
  ConsumerState<ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends ConsumerState<ReportSheet> {
  final _details = TextEditingController();
  ReportReason? _reason;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final reason = _reason;
    if (reason == null || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(moderationRepositoryProvider)
          .report(widget.target, reason, details: _details.text);
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (mounted) {
        setState(
          () => _error = apiErrorMessage(error, 'Could not send report'),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        UiText(
          'Why are you reporting this? Your report is anonymous.',
          size: UiTextSize.sm,
          color: ui.textMuted,
        ),
        Wrap(
          spacing: UiSpace.s2,
          runSpacing: UiSpace.s2,
          children: [
            for (final reason in ReportReason.values)
              UiChip(
                key: ValueKey('report-reason-${reason.name}'),
                label: reason.label,
                selected: _reason == reason,
                onTap: _busy ? null : () => setState(() => _reason = reason),
              ),
          ],
        ),
        UiInput(
          key: const ValueKey('report-details'),
          controller: _details,
          hint: 'Add details (optional)',
          minLines: 3,
          maxLines: 5,
          maxLength: reportDetailsMaxLength,
          enabled: !_busy,
        ),
        if (_error != null)
          UiText(_error!, size: UiTextSize.xs, color: ui.danger),
        UiButton(
          key: const ValueKey('report-submit'),
          label: 'Submit report',
          variant: UiButtonVariant.danger,
          fullWidth: true,
          loading: _busy,
          onPressed: _reason == null ? null : _submit,
        ),
      ],
    );
  }
}
