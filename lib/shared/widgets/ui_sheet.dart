import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_keyboard_done_bar.dart';
import 'ui_pressable.dart';
import 'ui_text.dart';

Future<T?> showUiSheet<T>(
  BuildContext context, {
  String? title,
  required WidgetBuilder builder,
  bool showCloseButton = true,
  bool isDismissible = true,
  bool fullHeight = false,
  EdgeInsets? padding,
}) {
  final ui = context.ui;
  final screenHeight = MediaQuery.sizeOf(context).height;
  final result = showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    isDismissible: isDismissible,
    enableDrag: isDismissible,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: ui.surface,
    barrierColor: ui.scrim,
    constraints: BoxConstraints(
      maxHeight: fullHeight ? screenHeight : screenHeight * 0.9,
    ),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(UiRadius.xl2)),
    ),
    builder: (sheetContext) {
      final bottomInset =
          MediaQuery.viewInsetsOf(sheetContext).bottom +
          uiKeyboardAccessoryInset(sheetContext);
      final header = title == null && !showCloseButton
          ? null
          : _UiSheetHeader(
              title: title,
              showCloseButton: showCloseButton,
              onClose: () {
                FocusManager.instance.primaryFocus?.unfocus();
                Navigator.of(sheetContext).pop();
              },
            );
      return Semantics(
        scopesRoute: true,
        explicitChildNodes: true,
        namesRoute: true,
        label: title,
        child: fullHeight
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ?header,
                  Expanded(child: builder(sheetContext)),
                ],
              )
            : SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  padding?.left ?? UiSpace.s6,
                  padding?.top ?? UiSpace.s2,
                  padding?.right ?? UiSpace.s6,
                  (padding?.bottom ?? UiSpace.s6) + bottomInset,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ?header,
                    if (header != null) const SizedBox(height: UiSpace.s4),
                    builder(sheetContext),
                  ],
                ),
              ),
      );
    },
  );
  return result.whenComplete(
    () => FocusManager.instance.primaryFocus?.unfocus(),
  );
}

class _UiSheetHeader extends StatelessWidget {
  const _UiSheetHeader({
    required this.title,
    required this.showCloseButton,
    required this.onClose,
  });

  final String? title;
  final bool showCloseButton;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final heading = title;
    return Row(
      spacing: UiSpace.s2,
      children: [
        Expanded(
          child: heading == null
              ? const SizedBox.shrink()
              : UiText(
                  heading,
                  size: UiTextSize.base,
                  weight: UiWeight.semibold,
                  color: ui.textHeading,
                ),
        ),
        if (showCloseButton) _UiSheetCloseButton(onPressed: onClose),
      ],
    );
  }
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
