import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui_colors.dart';

Future<T?> showUiSheet<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
  bool showCloseButton = true,
  bool isDismissible = true,
}) {
  final ui = context.ui;
  final maxHeight = MediaQuery.sizeOf(context).height * 0.9;
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    isDismissible: isDismissible,
    enableDrag: isDismissible,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: ui.surface,
    barrierColor: ui.scrim,
    constraints: BoxConstraints(maxHeight: maxHeight),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (sheetContext) {
      final bottomInset = MediaQuery.viewInsetsOf(sheetContext).bottom;
      return Semantics(
        scopesRoute: true,
        explicitChildNodes: true,
        namesRoute: true,
        label: title,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 8, 24, 24 + bottomInset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ui.textHeading,
                      ),
                    ),
                  ),
                  if (showCloseButton)
                    _UiSheetCloseButton(
                      onPressed: () => Navigator.of(sheetContext).pop(),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              builder(sheetContext),
            ],
          ),
        ),
      );
    },
  );
}

class _UiSheetCloseButton extends StatelessWidget {
  const _UiSheetCloseButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Tooltip(
      message: 'Close dialog',
      child: InkWell(
        onTap: onPressed,
        hoverColor: ui.hover,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: FaIcon(FontAwesomeIcons.xmark, size: 20, color: ui.textMuted),
        ),
      ),
    );
  }
}
