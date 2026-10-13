import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/social/models/create_post_request.dart';
import 'package:upfler_mobile/features/social/models/publishing_type.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/utils/post_markdown_style.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_attachment_pickers.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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

  Future<void> _submit() async {
    final content = _content.text.trim();
    if (content.isEmpty || _submitting) return;
    final title = _title.text.trim();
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
      spacing: 16,
      children: [
        Text(
          'Share your milestones, habits, or learnings with the UpFler community.',
          style: uiTextStyle(
            context,
            fontSize: 13,
            lineHeight: 18,
            color: ui.textMuted,
          ),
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
      spacing: 8,
      children: [
        Row(
          spacing: 4,
          children: [
            for (final (icon, tooltip, onTap) in tools)
              Tooltip(
                message: tooltip,
                child: IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: onTap,
                  icon: FaIcon(icon, size: 12, color: ui.textMuted),
                ),
              ),
            const Spacer(),
            Text(
              'Markdown Supported',
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.textFaded,
              ),
            ),
          ],
        ),
        UiInput(
          controller: _content,
          hint: 'What did you learn or achieve today? Use Markdown lists, checklists (- [x]), code blocks, quotes...',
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
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: ui.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ui.border),
          ),
          child: SingleChildScrollView(
            child: text.isEmpty
                ? Text(
                    'Nothing to preview yet. Write something in Markdown!',
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.textMuted,
                    ).copyWith(fontStyle: FontStyle.italic),
                  )
                : MarkdownBody(
                    data: value.text,
                    shrinkWrap: true,
                    styleSheet: postMarkdownStyle(context),
                    checkboxBuilder: (checked) =>
                        postCheckbox(context, checked),
                  ),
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
      spacing: 8,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            Text(
              'Attach Activities & Milestones',
              style: uiTextStyle(
                context,
                fontSize: 13,
                lineHeight: 18,
                color: ui.textHeading,
                fontWeight: FontWeight.w600,
              ),
            ),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final (picker, label, icon, color) in pickers)
                  _PickerChip(
                    label: label,
                    icon: icon,
                    iconColor: color,
                    active: _picker == picker,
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
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < _attachments.length; i++)
                _AttachmentChip(
                  attachment: _attachments[i],
                  onRemove: () => setState(() => _attachments.removeAt(i)),
                ),
            ],
          ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    final ui = context.ui;
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _content,
      builder: (context, value, _) {
        final canPublish = value.text.trim().isNotEmpty && !_submitting;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Divider(height: 1, color: ui.border),
            Row(
              spacing: 8,
              children: [
                Text(
                  'Audience:',
                  style: uiTextStyle(
                    context,
                    fontSize: 13,
                    lineHeight: 18,
                    color: ui.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Expanded(
                  child: UiTabs(
                    compact: true,
                    tabs: const [
                      UiTab(
                        label: 'Public',
                        icon: FaIcon(FontAwesomeIcons.globe, size: 11),
                      ),
                      UiTab(
                        label: 'Friends',
                        icon: FaIcon(FontAwesomeIcons.userGroup, size: 11),
                      ),
                      UiTab(
                        label: 'Private',
                        icon: FaIcon(FontAwesomeIcons.lock, size: 11),
                      ),
                    ],
                    selectedIndex: _publishing.index,
                    onChanged: (index) => setState(() {
                      _publishing = PublishingType.values.firstWhere(
                        (type) => type.index == index,
                      );
                    }),
                  ),
                ),
              ],
            ),
            Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                if (_submitError != null)
                  Text(
                    _submitError!,
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.danger,
                    ),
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

class _PickerChip extends StatelessWidget {
  const _PickerChip({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.active,
    required this.onTap,
  });

  final String label;
  final FaIconData icon;
  final Color iconColor;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final foreground = active ? ui.textInverse : ui.textMuted;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? ui.bold : ui.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: active ? ui.bold : ui.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            FaIcon(
              icon,
              size: 11,
              color: active ? ui.accentContrast : iconColor,
            ),
            Text(
              label,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: foreground,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.attachment, required this.onRemove});

  final DraftAttachment attachment;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ui.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          FaIcon(attachment.icon, size: 11, color: attachment.color),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 200),
            child: Text(
              attachment.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.text,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          InkWell(
            onTap: onRemove,
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: FaIcon(
                FontAwesomeIcons.xmark,
                size: 10,
                color: ui.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
