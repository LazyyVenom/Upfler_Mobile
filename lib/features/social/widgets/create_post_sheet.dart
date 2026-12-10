import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/analytics/replay_mask.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/social/models/create_post_request.dart';
import 'package:upfler_mobile/features/social/models/post_text.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_attachment_pickers.dart';
import 'package:upfler_mobile/features/social/widgets/mention_text_field.dart';
import 'package:upfler_mobile/features/social/widgets/post_markdown_body.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_chip.dart';
import 'package:upfler_mobile/shared/widgets/ui_divider.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_visibility_toggle.dart';

Future<bool?> showCreatePostSheet(BuildContext context) {
  return showUiSheet<bool>(
    context,
    title: 'Create Community Post',
    builder: (_) => const CreatePostForm(),
  );
}

enum _Picker { habit, learning, goal, task }

class CreatePostForm extends ConsumerStatefulWidget {
  const CreatePostForm({super.key});

  @override
  ConsumerState<CreatePostForm> createState() => _CreatePostFormState();
}

class _CreatePostFormState extends ConsumerState<CreatePostForm> {
  final _title = TextEditingController();
  final _content = TextEditingController();
  PublishingType _publishing = PublishingType.public;
  int _tab = 0;
  bool _submitting = false;
  String? _submitError;
  final List<DraftAttachment> _attachments = [];
  _Picker? _picker;

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  void _insertMarkdown(String prefix, [String suffix = '']) {
    final text = _content.text;
    final selection = _content.selection;
    final start = selection.isValid ? selection.start : text.length;
    final end = selection.isValid ? selection.end : text.length;
    final selected = text.substring(start, end);
    final body = selected.isEmpty ? 'text' : selected;
    _content.value = TextEditingValue(
      text: text.replaceRange(start, end, '$prefix$body$suffix'),
      selection: TextSelection(
        baseOffset: start + prefix.length,
        extentOffset: start + prefix.length + body.length,
      ),
    );
  }

  void _insertBlock(String block) {
    final text = _content.text;
    final selection = _content.selection;
    final start = selection.isValid ? selection.start : text.length;
    final end = selection.isValid ? selection.end : text.length;
    _content.value = TextEditingValue(
      text: text.replaceRange(start, end, block),
      selection: TextSelection.collapsed(offset: start + block.length),
    );
  }

  void _togglePicker(_Picker picker) {
    setState(() => _picker = _picker == picker ? null : picker);
  }

  void _addAttachment(DraftAttachment attachment) {
    setState(() {
      _attachments.add(attachment);
      _picker = null;
    });
  }

  void _closePicker() => setState(() => _picker = null);

  bool get _canPublish =>
      !_submitting &&
      canPublishPost(
        title: _title.text,
        content: _content.text,
        attachmentCount: _attachments.length,
      );

  Future<void> _submit() async {
    if (!_canPublish) return;
    final title = _title.text.trim();
    final content = _content.text.trim();
    setState(() {
      _submitting = true;
      _submitError = null;
    });
    try {
      await ref
          .read(socialFeedProvider.notifier)
          .addPost(
            CreatePostRequest(
              title: title.isEmpty ? null : title,
              content: content,
              publishingType: _publishing,
              attachments: [for (final a in _attachments) a.request],
            ),
          );
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted || isCancelled(error)) return;
      setState(() {
        _submitting = false;
        _submitError = apiErrorMessage(error, 'Failed to publish post');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        UiText(
          'Share your milestones, habits, or learnings with the UpFler community.',
          size: UiTextSize.sm,
          color: ui.textMuted,
        ),
        UiInput(
          controller: _title,
          hint: 'Headline / Title (optional)',
          maxLength: 200,
        ),
        UiTabs(
          compact: true,
          tabs: const [
            UiTab(label: 'Write'),
            UiTab(label: 'Preview'),
          ],
          selectedIndex: _tab,
          onChanged: (index) => setState(() => _tab = index),
        ),
        if (_tab == 0) _buildEditor(context) else _buildPreview(context),
        _buildAttachments(context),
        _buildFooter(context),
      ],
    );
  }

  Widget _buildEditor(BuildContext context) {
    final ui = context.ui;
    final tools = <(FaIconData, String, VoidCallback)>[
      (FontAwesomeIcons.bold, 'Bold', () => _insertMarkdown('**', '**')),
      (FontAwesomeIcons.italic, 'Italic', () => _insertMarkdown('*', '*')),
      (FontAwesomeIcons.code, 'Inline Code', () => _insertMarkdown('`', '`')),
      (FontAwesomeIcons.quoteRight, 'Quote', () => _insertMarkdown('> ')),
      (FontAwesomeIcons.listUl, 'Bullet List', () => _insertMarkdown('- ')),
      (
        FontAwesomeIcons.squareCheck,
        'Checklist',
        () => _insertBlock('- [x] Done\n- [ ] Next'),
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s2,
      children: [
        Row(
          spacing: UiSpace.s1,
          children: [
            for (final (icon, tooltip, onTap) in tools)
              Tooltip(
                message: tooltip,
                child: UiButton(
                  iconOnly: true,
                  variant: UiButtonVariant.ghost,
                  size: UiButtonSize.xs,
                  semanticLabel: tooltip,
                  leftIcon: FaIcon(icon, size: UiIconSize.sm),
                  onPressed: onTap,
                ),
              ),
            const Spacer(),
            UiText(
              'Markdown Supported',
              size: UiTextSize.s11,
              color: ui.textFaded,
            ),
          ],
        ),
        MentionTextField(
          controller: _content,
          hint: 'What did you learn or achieve today? Use Markdown lists, checklists (- [x]), code blocks, quotes, @mentions...',
          minLines: 5,
          maxLines: 10,
        ),
      ],
    );
  }

  Widget _buildPreview(BuildContext context) {
    final ui = context.ui;
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _content,
      builder: (context, value, _) {
        final text = value.text.trim();
        return Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 120, maxHeight: 256),
          padding: const EdgeInsets.all(UiSpace.s3_5),
          decoration: BoxDecoration(
            color: ui.surface,
            borderRadius: UiRadius.brXl,
            border: Border.all(color: ui.border),
          ),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: text.isEmpty
                ? UiText(
                    'Nothing to preview yet. Write something in Markdown!',
                    size: UiTextSize.xs,
                    color: ui.textMuted,
                    italic: true,
                  )
                : ReplayMask(child: PostMarkdownBody(data: value.text)),
          ),
        );
      },
    );
  }

  Widget _buildAttachments(BuildContext context) {
    final ui = context.ui;
    final pickers = [
      (_Picker.habit, '+ Habit', FontAwesomeIcons.fire, ui.warning),
      (_Picker.learning, '+ Learning', FontAwesomeIcons.lightbulb, ui.accent),
      (_Picker.goal, '+ Goal', FontAwesomeIcons.bullseye, ui.accent),
      (_Picker.task, '+ Task', FontAwesomeIcons.squareCheck, ui.accent),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s2,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: UiSpace.s2,
          runSpacing: UiSpace.s2,
          children: [
            UiText(
              'Attach Activities & Milestones',
              size: UiTextSize.sm,
              weight: UiWeight.semibold,
              color: ui.textHeading,
            ),
            Wrap(
              spacing: UiSpace.s1_5,
              runSpacing: UiSpace.s1_5,
              children: [
                for (final (picker, label, icon, color) in pickers)
                  UiChip(
                    label: label,
                    leadingIcon: FaIcon(
                      icon,
                      size: UiIconSize.xs,
                      color: _picker == picker ? null : color,
                    ),
                    selected: _picker == picker,
                    shape: UiChipShape.rounded,
                    onTap: () => _togglePicker(picker),
                  ),
              ],
            ),
          ],
        ),
        switch (_picker) {
          _Picker.habit => HabitAttachmentPicker(
            onAttach: _addAttachment,
            onCancel: _closePicker,
          ),
          _Picker.learning => LearningAttachmentPicker(
            onAttach: _addAttachment,
            onCancel: _closePicker,
          ),
          _Picker.goal => GoalAttachmentPicker(
            onAttach: _addAttachment,
            onCancel: _closePicker,
          ),
          _Picker.task => TaskAttachmentPicker(
            onAttach: _addAttachment,
            onCancel: _closePicker,
          ),
          null => const SizedBox.shrink(),
        },
        if (_attachments.isNotEmpty)
          Wrap(
            spacing: UiSpace.s2,
            runSpacing: UiSpace.s2,
            children: [
              for (var i = 0; i < _attachments.length; i++)
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 200),
                  child: UiChip(
                    label: _attachments[i].label,
                    leadingIcon: FaIcon(
                      _attachments[i].icon,
                      size: UiIconSize.xs,
                      color: _attachments[i].color,
                    ),
                    onRemove: () => setState(() => _attachments.removeAt(i)),
                    removeLabel: 'Remove ${_attachments[i].label}',
                  ),
                ),
            ],
          ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    final ui = context.ui;
    return ListenableBuilder(
      listenable: Listenable.merge([_title, _content]),
      builder: (context, _) {
        final canPublish = _canPublish;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: UiSpace.s3,
          children: [
            const UiDivider(),
            Row(
              spacing: UiSpace.s2,
              children: [
                UiText(
                  'Audience:',
                  size: UiTextSize.sm,
                  weight: UiWeight.medium,
                  color: ui.textMuted,
                ),
                Expanded(
                  child: UiVisibilityToggle(
                    value: _publishing,
                    onChanged: (value) => setState(() => _publishing = value),
                  ),
                ),
              ],
            ),
            Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: UiSpace.s2,
              runSpacing: UiSpace.s2,
              children: [
                if (_submitError != null)
                  UiText(_submitError!, size: UiTextSize.xs, color: ui.danger)
                else if (!canPublish && !_submitting)
                  UiText(
                    'Add a title, text or an attachment',
                    size: UiTextSize.xs,
                    color: ui.textMuted,
                  ),
                UiButton(
                  label: 'Cancel',
                  variant: UiButtonVariant.outline,
                  size: UiButtonSize.sm,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                UiButton(
                  label: 'Publish Post',
                  size: UiButtonSize.sm,
                  loading: _submitting,
                  onPressed: canPublish ? _submit : null,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
