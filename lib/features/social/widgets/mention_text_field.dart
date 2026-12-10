import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/models/user_search.dart';
import 'package:upfler_mobile/features/social/providers/user_search_provider.dart';
import 'package:upfler_mobile/features/social/utils/mentions.dart';
import 'package:upfler_mobile/features/social/widgets/person_row.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';

const mentionSuggestionLimit = 5;
const mentionSearchDebounce = Duration(milliseconds: 250);

class MentionTextField extends ConsumerStatefulWidget {
  const MentionTextField({
    super.key,
    required this.controller,
    this.focusNode,
    this.hint,
    this.minLines,
    this.maxLines = 1,
    this.maxLength,
    this.size = UiInputSize.md,
    this.enabled = true,
    this.suggestionsAbove = false,
    this.textInputAction,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String? hint;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;
  final UiInputSize size;
  final bool enabled;
  final bool suggestionsAbove;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;

  @override
  ConsumerState<MentionTextField> createState() => _MentionTextFieldState();
}

class _MentionTextFieldState extends ConsumerState<MentionTextField> {
  FocusNode? _ownFocusNode;
  Timer? _debounce;
  ActiveMention? _active;
  String? _query;

  FocusNode get _focusNode =>
      widget.focusNode ?? (_ownFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
    _focusNode.addListener(_onChanged);
  }

  @override
  void didUpdateWidget(MentionTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onChanged);
      widget.controller.addListener(_onChanged);
    }
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _ownFocusNode)?.removeListener(_onChanged);
      _focusNode.addListener(_onChanged);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    widget.controller.removeListener(_onChanged);
    _focusNode.removeListener(_onChanged);
    _ownFocusNode?.dispose();
    super.dispose();
  }

  void _onChanged() {
    final active = _focusNode.hasFocus
        ? activeMentionAt(widget.controller.value)
        : null;
    if (active == _active) return;
    _debounce?.cancel();
    setState(() {
      _active = active;
      if (active == null) _query = null;
    });
    if (active == null) return;
    _debounce = Timer(mentionSearchDebounce, () {
      if (mounted) setState(() => _query = active.query);
    });
  }

  void _select(UserSearch user) {
    final active = _active;
    if (active == null) return;
    final next = insertMention(widget.controller.value, active, user.username);
    final maxLength = widget.maxLength;
    if (maxLength != null && next.text.length > maxLength) return;
    _debounce?.cancel();
    widget.controller.value = next;
    ref.track(AnalyticsEvents.mentionInserted);
  }

  @override
  Widget build(BuildContext context) {
    final field = UiInput(
      controller: widget.controller,
      focusNode: _focusNode,
      hint: widget.hint,
      minLines: widget.minLines,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
      size: widget.size,
      enabled: widget.enabled,
      textInputAction: widget.textInputAction,
      onSubmitted: widget.onSubmitted,
    );
    final query = _query;
    final suggestions = _active == null || query == null
        ? const <UserSearch>[]
        : _visible(ref.watch(userSearchProvider(query)).value ?? const []);
    if (suggestions.isEmpty) return field;
    final panel = TextFieldTapRegion(
      child: _MentionSuggestions(users: suggestions, onSelect: _select),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: UiSpace.s1_5,
      children: widget.suggestionsAbove ? [panel, field] : [field, panel],
    );
  }

  List<UserSearch> _visible(List<UserSearch> users) {
    final me = ref.watch(currentUsernameProvider)?.toLowerCase();
    return users
        .where((user) => user.username.toLowerCase() != me)
        .take(mentionSuggestionLimit)
        .toList();
  }
}

class _MentionSuggestions extends StatelessWidget {
  const _MentionSuggestions({required this.users, required this.onSelect});

  final List<UserSearch> users;
  final ValueChanged<UserSearch> onSelect;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      key: const ValueKey('mention-suggestions'),
      constraints: const BoxConstraints(maxHeight: personRowHeight * 3.5),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border, width: UiBorder.width),
        boxShadow: UiShadow.md,
      ),
      child: SingleChildScrollView(
        child: PersonList(
          children: [
            for (final user in users)
              PersonRow(
                key: ValueKey('mention-${user.username}'),
                username: user.username,
                name: [user.firstName, user.lastName ?? ''].join(' ').trim(),
                avatarUrl: user.avatarUrl,
                onTap: () => onSelect(user),
              ),
          ],
        ),
      ),
    );
  }
}
