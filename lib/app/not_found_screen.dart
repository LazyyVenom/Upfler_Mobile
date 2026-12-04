import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key, this.error});

  final Object? error;

  @override
  Widget build(BuildContext context) {
    final kind = error == null ? FailureKind.notFound : failureKindOf(error);
    return Scaffold(
      backgroundColor: context.ui.base,
      body: SafeArea(child: UiFailureView(kind: kind)),
    );
  }
}
