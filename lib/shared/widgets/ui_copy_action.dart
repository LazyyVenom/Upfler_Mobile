import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'ui_toast.dart';

const Duration uiCopiedDuration = Duration(milliseconds: 1500);

class UiCopyAction extends StatefulWidget {
  const UiCopyAction({
    super.key,
    required this.text,
    required this.builder,
    this.onCopied,
    this.errorText = 'Could not copy',
  });

  final String text;
  final Widget Function(BuildContext context, bool copied, VoidCallback copy)
  builder;
  final VoidCallback? onCopied;
  final String errorText;

  @override
  State<UiCopyAction> createState() => _UiCopyActionState();
}

class _UiCopyActionState extends State<UiCopyAction> {
  bool _copied = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    final toast = UiToast.maybeOf(context);
    try {
      await Clipboard.setData(ClipboardData(text: widget.text));
    } catch (_) {
      toast?.push(text: widget.errorText);
      return;
    }
    if (!mounted) return;
    unawaited(HapticFeedback.lightImpact());
    setState(() => _copied = true);
    widget.onCopied?.call();
    _timer?.cancel();
    _timer = Timer(uiCopiedDuration, () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _copied, _copy);
}
