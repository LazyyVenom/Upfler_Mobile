import 'package:flutter/widgets.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

class ReplayMask extends StatelessWidget {
  const ReplayMask({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => PostHogMaskWidget(child: child);
}

class ReplayRoot extends StatelessWidget {
  const ReplayRoot({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => PostHogWidget(child: child);
}
