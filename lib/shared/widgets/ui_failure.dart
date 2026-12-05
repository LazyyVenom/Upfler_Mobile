import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/api/failure_kind.dart';
import 'package:upfler_mobile/core/api/network_status.dart';

import '../layout/tab_paths.dart';
import '../theme/app_theme.dart';
import '../theme/ui.dart';
import 'ui_button.dart';
import 'ui_failure_pet.dart';

export 'package:upfler_mobile/core/api/failure_kind.dart';

export 'ui_failure_pet.dart';

typedef FailureCopy = ({String eyebrow, String title, String body});

FailureCopy failureCopyOf(FailureKind kind) => switch (kind) {
  FailureKind.notFound => (
    eyebrow: '404',
    title: 'This page wandered off',
    body:
        'Our owl looked everywhere. It may have moved, or the link is a '
        'little off.',
  ),
  FailureKind.broken => (
    eyebrow: 'Oops',
    title: "Something broke. We've been notified.",
    body:
        'Our dragon dozed off mid-task. Give it another go while we '
        'take a look.',
  ),
  FailureKind.offline => (
    eyebrow: 'No signal',
    title: "You're offline",
    body:
        "Our pup is sniffing around for signal. We'll pick up right where "
        'you left off once you are back.',
  ),
  FailureKind.couldNotLoad => (
    eyebrow: 'Hiccup',
    title: "Couldn't load this",
    body:
        'The server tripped over its own tail. Give it another try in a '
        'moment.',
  ),
  FailureKind.rateLimited => (
    eyebrow: 'Easy now',
    title: 'Slow down a little',
    body:
        'Even our cat needs to catch its breath. Try again in a few '
        'seconds.',
  ),
  FailureKind.sessionExpired => (
    eyebrow: 'Signed out',
    title: 'Your session took a nap',
    body:
        'For your safety we signed you out. Sign back in to pick up right '
        'where you left off.',
  ),
};

String? _serverDetail(Object? error, FailureKind kind) {
  if (kind != FailureKind.couldNotLoad || error is! DioException) return null;
  final status = error.response?.statusCode;
  if (status == null || status < 400 || status >= 500) return null;
  final detail = apiErrorMessage(error, '');
  return detail.isEmpty ? null : detail;
}

void _goHome(BuildContext context) => GoRouter.maybeOf(context)?.go(feedPath);

Widget _failureShell(
  FailureKind kind,
  VoidCallback? onRetry,
  Widget child, {
  required bool report,
}) {
  final shown = FailureShown(
    kind: report ? kind.analyticsName : null,
    child: child,
  );
  if (kind != FailureKind.offline || onRetry == null) return shown;
  return _RetryWhenOnline(onRetry: onRetry, child: shown);
}

class FailureShown extends StatefulWidget {
  const FailureShown({super.key, required this.kind, required this.child});

  final String? kind;
  final Widget child;

  @override
  State<FailureShown> createState() => _FailureShownState();
}

class _FailureShownState extends State<FailureShown> {
  @override
  void initState() {
    super.initState();
    _report();
  }

  @override
  void didUpdateWidget(FailureShown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.kind != widget.kind) _report();
  }

  void _report() {
    final kind = widget.kind;
    if (kind == null) return;
    final scope = context
        .findAncestorWidgetOfExactType<UncontrolledProviderScope>();
    scope?.container.read(analyticsProvider).capture(
      AnalyticsEvents.failureShown,
      {AnalyticsProps.kind: kind},
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _RetryWhenOnline extends ConsumerWidget {
  const _RetryWhenOnline({required this.onRetry, required this.child});

  final VoidCallback onRetry;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(networkStatusProvider, (previous, online) {
      if (previous == false && online) onRetry();
    });
    return child;
  }
}

class UiFailureView extends StatelessWidget {
  const UiFailureView({
    super.key,
    this.error,
    this.kind,
    this.onRetry,
    this.onHome,
    this.showHome = true,
    this.report = true,
  });

  final Object? error;
  final FailureKind? kind;
  final VoidCallback? onRetry;
  final VoidCallback? onHome;
  final bool showHome;
  final bool report;

  FailureKind get resolvedKind => kind ?? failureKindOf(error);

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final kind = resolvedKind;
    final copy = failureCopyOf(kind);
    final body = _serverDetail(error, kind) ?? copy.body;
    final retry = kind == FailureKind.notFound ? null : onRetry;
    final home = showHome ? (onHome ?? () => _goHome(context)) : null;
    return _failureShell(
      kind,
      onRetry,
      report: report,
      ColoredBox(
        color: ui.base,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(UiSpace.s6),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Column(
                key: ValueKey('failure-view-${kind.name}'),
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: UiSpace.s48 * 0.85,
                    height: UiSpace.s48 * 0.85,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ui.surface,
                      shape: BoxShape.circle,
                      border: Border.all(color: ui.borderSubtle),
                    ),
                    child: UiFailurePet(kind: kind, size: UiSpace.s28),
                  ),
                  const SizedBox(height: UiSpace.s6),
                  Text(
                    copy.eyebrow.toUpperCase(),
                    style: context.text(
                      UiTextSize.xs,
                      weight: UiWeight.semibold,
                      tracking: UiTracking.wide,
                      color: ui.textFaded,
                    ),
                  ),
                  const SizedBox(height: UiSpace.s2),
                  Text(
                    copy.title,
                    textAlign: TextAlign.center,
                    style: context.text(
                      UiTextSize.xl,
                      weight: UiWeight.bold,
                      tracking: UiTracking.tight,
                      color: ui.textHeading,
                    ),
                  ),
                  const SizedBox(height: UiSpace.s2),
                  Text(
                    body,
                    textAlign: TextAlign.center,
                    style: context.text(
                      UiTextSize.sm,
                      leading: UiLeading.relaxed,
                      color: ui.textMuted,
                    ),
                  ),
                  const SizedBox(height: UiSpace.s6),
                  if (retry != null)
                    UiButton(
                      label: 'Try again',
                      fullWidth: true,
                      leftIcon: const FaIcon(
                        FontAwesomeIcons.arrowRotateRight,
                        size: UiIconSize.sm,
                      ),
                      onPressed: retry,
                    ),
                  if (retry != null && home != null)
                    const SizedBox(height: UiSpace.s2),
                  if (home != null)
                    UiButton(
                      label: 'Go home',
                      fullWidth: true,
                      variant: retry == null
                          ? UiButtonVariant.primary
                          : UiButtonVariant.ghost,
                      leftIcon: const FaIcon(
                        FontAwesomeIcons.house,
                        size: UiIconSize.sm,
                      ),
                      onPressed: home,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class UiFailureInline extends StatelessWidget {
  const UiFailureInline({
    super.key,
    this.error,
    this.kind,
    this.onRetry,
    this.report = true,
  });

  final Object? error;
  final FailureKind? kind;
  final VoidCallback? onRetry;
  final bool report;

  FailureKind get resolvedKind => kind ?? failureKindOf(error);

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final kind = resolvedKind;
    final copy = failureCopyOf(kind);
    final body = _serverDetail(error, kind) ?? copy.body;
    final retry = onRetry;
    return _failureShell(
      kind,
      retry,
      report: report,
      Container(
        key: ValueKey('failure-inline-${kind.name}'),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: UiSpace.s4,
          vertical: UiSpace.s5,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            UiFailurePet(kind: kind, size: UiSpace.s16),
            const SizedBox(height: UiSpace.s2),
            Text(
              copy.title,
              textAlign: TextAlign.center,
              style: context.text(
                UiTextSize.sm,
                weight: UiWeight.semibold,
                color: ui.textHeading,
              ),
            ),
            const SizedBox(height: UiSpace.s1),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 280),
              child: Text(
                body,
                textAlign: TextAlign.center,
                style: context.text(UiTextSize.xs, color: ui.textMuted),
              ),
            ),
            if (retry != null) ...[
              const SizedBox(height: UiSpace.s3),
              UiButton(
                label: 'Retry',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.xs,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.arrowRotateRight,
                  size: UiIconSize.xs,
                ),
                onPressed: retry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class UiFailureNotice extends StatelessWidget {
  const UiFailureNotice({super.key, required this.kind, this.onDismiss});

  final FailureKind kind;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final copy = failureCopyOf(kind);
    final dismiss = onDismiss;
    final notice = Container(
      key: ValueKey('failure-notice-${kind.name}'),
      padding: const EdgeInsets.all(UiSpace.s3),
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          UiFailurePet(kind: kind, size: UiSpace.s12),
          const SizedBox(width: UiSpace.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  copy.title,
                  style: context.text(
                    UiTextSize.sm,
                    weight: UiWeight.semibold,
                    color: ui.textHeading,
                  ),
                ),
                const SizedBox(height: UiSpace.s0_5),
                Text(
                  copy.body,
                  style: context.text(UiTextSize.xs, color: ui.textMuted),
                ),
              ],
            ),
          ),
          if (dismiss != null)
            UiButton(
              iconOnly: true,
              semanticLabel: 'Dismiss',
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.xs,
              leftIcon: const FaIcon(
                FontAwesomeIcons.xmark,
                size: UiIconSize.sm,
              ),
              onPressed: dismiss,
            ),
        ],
      ),
    );
    return FailureShown(kind: kind.analyticsName, child: notice);
  }
}

class UiOfflineBanner extends ConsumerWidget {
  const UiOfflineBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final online = ref.watch(networkStatusProvider);
    final ui = context.ui;
    return IgnorePointer(
      child: AnimatedSwitcher(
        duration: UiMotion.normal,
        switchInCurve: UiMotion.curve,
        switchOutCurve: UiMotion.curve,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SizeTransition(sizeFactor: animation, child: child),
        ),
        child: online
            ? const SizedBox.shrink(key: ValueKey('online'))
            : Center(
                key: const ValueKey('offline-banner'),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(
                    UiSpace.s2,
                    UiSpace.s1,
                    UiSpace.s3,
                    UiSpace.s1,
                  ),
                  decoration: BoxDecoration(
                    color: ui.surfaceRaised,
                    borderRadius: UiRadius.brFull,
                    border: Border.all(color: ui.border),
                    boxShadow: UiShadow.sm,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const UiFailurePet(
                        kind: FailureKind.offline,
                        size: UiSpace.s6,
                      ),
                      const SizedBox(width: UiSpace.s1_5),
                      Text(
                        "You're offline · showing what we have",
                        style: context.text(
                          UiTextSize.xs,
                          weight: UiWeight.medium,
                          color: ui.text,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

Widget buildFailureErrorWidget(FlutterErrorDetails details) =>
    UiBuildFailure(details: details);

class UiBuildFailure extends StatelessWidget {
  const UiBuildFailure({super.key, required this.details});

  final FlutterErrorDetails details;

  void _retry(BuildContext context) {
    context.visitAncestorElements((element) {
      element.markNeedsBuild();
      return false;
    });
  }

  @override
  Widget build(BuildContext context) {
    void retry() => _retry(context);
    Widget content = LayoutBuilder(
      builder: (context, constraints) {
        final roomy =
            constraints.hasBoundedHeight &&
            constraints.maxHeight >= 420 &&
            constraints.maxWidth >= 280;
        return roomy
            ? UiFailureView(
                kind: FailureKind.broken,
                onRetry: retry,
                report: false,
              )
            : UiFailureInline(
                kind: FailureKind.broken,
                onRetry: retry,
                report: false,
              );
      },
    );
    content = FailureShown(kind: crashFailure, child: content);
    content = Material(type: MaterialType.transparency, child: content);
    final theme = Theme.of(context);
    if (theme.extension<UiColors>() == null) {
      final dark =
          MediaQuery.maybePlatformBrightnessOf(context) == Brightness.dark;
      content = Theme(
        data: dark
            ? buildAppTheme(UiColors.dark(), Brightness.dark)
            : buildAppTheme(UiColors.light(), Brightness.light),
        child: content,
      );
    }
    if (Directionality.maybeOf(context) == null) {
      content = Directionality(
        textDirection: TextDirection.ltr,
        child: content,
      );
    }
    return content;
  }
}
