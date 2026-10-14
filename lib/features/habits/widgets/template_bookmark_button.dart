import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/bookmarks/providers/template_bookmarks_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

class TemplateBookmarkButton extends ConsumerStatefulWidget {
  const TemplateBookmarkButton({super.key, required this.templateId});

  final String templateId;

  @override
  ConsumerState<TemplateBookmarkButton> createState() =>
      _TemplateBookmarkButtonState();
}

class _TemplateBookmarkButtonState
    extends ConsumerState<TemplateBookmarkButton> {
  @override
  void initState() {
    super.initState();
    ref.read(templateBookmarksProvider.notifier).load();
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(templateBookmarksProvider);
    final saved = state.isSaved(widget.templateId);
    return Tooltip(
      message: saved ? 'Saved' : 'Save template',
      child: UiButton(
        iconOnly: true,
        variant: UiButtonVariant.ghost,
        size: UiButtonSize.sm,
        semanticLabel: saved ? 'Saved' : 'Save template',
        foregroundColor: saved ? ui.accent : null,
        leftIcon: FaIcon(
          saved ? FontAwesomeIcons.solidBookmark : FontAwesomeIcons.bookmark,
          size: UiIconSize.md,
        ),
        onPressed: state.loaded
            ? () => runSocialAction(
                context,
                () => ref
                    .read(templateBookmarksProvider.notifier)
                    .toggle(widget.templateId),
                failure: 'Could not update bookmark',
              )
            : null,
      ),
    );
  }
}
