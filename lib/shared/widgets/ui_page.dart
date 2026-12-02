import 'package:flutter/material.dart';

import '../theme/ui.dart';
import 'ui_app_bar.dart';

class UiPage extends StatelessWidget {
  const UiPage({super.key, this.appBar, required this.body, this.onRefresh});

  final UiAppBar? appBar;
  final Widget body;
  final Future<void> Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    Widget content = body;
    if (onRefresh != null) {
      content = RefreshIndicator(
        color: ui.accent,
        backgroundColor: ui.surfaceRaised,
        onRefresh: onRefresh!,
        child: content,
      );
    }
    return Scaffold(
      backgroundColor: ui.base,
      appBar: appBar,
      body: SafeArea(
        top: appBar == null,
        bottom: false,
        left: false,
        right: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ScrollConfiguration(
              behavior: const _DragDismissBehavior(),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

class _DragDismissBehavior extends MaterialScrollBehavior {
  const _DragDismissBehavior();

  @override
  ScrollViewKeyboardDismissBehavior getKeyboardDismissBehavior(
    BuildContext context,
  ) => ScrollViewKeyboardDismissBehavior.onDrag;
}
