import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/external_links.dart';

class AuthConsent extends StatelessWidget {
  const AuthConsent({super.key, required this.onOpen});

  final ValueChanged<Uri> onOpen;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Text.rich(
      TextSpan(
        style: context.text(
          UiTextSize.xs,
          color: ui.textMuted,
          leading: UiLeading.relaxed,
        ),
        children: [
          const TextSpan(text: 'By continuing, you agree to our '),
          _link(context, 'Terms of Use', termsUri),
          const TextSpan(text: ' and '),
          _link(context, 'Privacy Policy', privacyUri),
          const TextSpan(text: ' and confirm you are 13 or older.'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  InlineSpan _link(BuildContext context, String label, Uri uri) {
    void open() => onOpen(uri);
    return WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: Semantics(
        link: true,
        label: label,
        onTap: open,
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          excludeFromSemantics: true,
          onTap: open,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: UiSpace.s1),
            child: Text(
              label,
              style: context.text(
                UiTextSize.xs,
                weight: UiWeight.semibold,
                color: context.ui.textSecondary,
                leading: UiLeading.none,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
