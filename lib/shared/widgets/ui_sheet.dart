import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_pressable.dart';
import 'ui_text.dart';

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
      borderRadius: BorderRadius.vertical(top: Radius.circular(UiRadius.xl2)),
    ),
    builder: (sheetContext) {
      final bottomInset = MediaQuery.viewInsetsOf(sheetContext).bottom;
      return Semantics(
        scopesRoute: true,
        explicitChildNodes: true,
        namesRoute: true,
        label: title,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            UiSpace.s6,
            UiSpace.s2,
            UiSpace.s6,
            UiSpace.s6 + bottomInset,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: UiSpace.s2,
                children: [
                  Expanded(
                    child: UiText(
                      title,
                      size: UiTextSize.base,
                      weight: UiWeight.semibold,
                      color: ui.textHeading,
                    ),
                  ),
                  if (showCloseButton)
                    _UiSheetCloseButton(
                      onPressed: () => Navigator.of(sheetContext).pop(),
                    ),
                ],
              ),
              const SizedBox(height: UiSpace.s4),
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
      child: Semantics(
        button: true,
        label: 'Close dialog',
        child: UiPressable(
          onTap: onPressed,
          builder: (context, pressed) => DecoratedBox(
            decoration: BoxDecoration(
              color: pressed ? ui.hover : null,
              borderRadius: UiRadius.brXl,
            ),
            child: Padding(
              padding: const EdgeInsets.all(UiSpace.s2),
              child: FaIcon(
                FontAwesomeIcons.xmark,
                size: UiIconSize.xl,
                color: pressed ? ui.text : ui.textMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
