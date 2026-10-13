import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/bookmarks/providers/template_bookmarks_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';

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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(templateBookmarksProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(templateBookmarksProvider);
    final saved = state.isSaved(widget.templateId);
    return Tooltip(
      message: saved ? 'Saved' : 'Save template',
      child: UiPressable(
        onTap: state.loaded
            ? () => runSocialAction(
                context,
                () => ref
                    .read(templateBookmarksProvider.notifier)
                    .toggle(widget.templateId),
                failure: 'Could not update bookmark',
              )
            : null,
        builder: (context, pressed) => Padding(
          padding: const EdgeInsets.all(6),
          child: Opacity(
            opacity: state.loaded ? 1 : 0.5,
            child: FaIcon(
              saved
                  ? FontAwesomeIcons.solidBookmark
                  : FontAwesomeIcons.bookmark,
              size: 12,
              color: saved ? ui.accent : (pressed ? ui.text : ui.textMuted),
            ),
          ),
        ),
      ),
    );
  }
}
