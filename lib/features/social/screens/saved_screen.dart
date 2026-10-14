import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_item.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_target.dart';
import 'package:upfler_mobile/features/bookmarks/providers/template_bookmarks_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

const _savedPageSize = 20;

enum _SavedTab { all, posts, templates }

BookmarkTarget? _tabType(_SavedTab tab) => switch (tab) {
  _SavedTab.all => null,
  _SavedTab.posts => BookmarkTarget.post,
  _SavedTab.templates => BookmarkTarget.habitTemplate,
};

class SavedScreen extends ConsumerStatefulWidget {
  const SavedScreen({super.key});

  @override
  ConsumerState<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends ConsumerState<SavedScreen> {
  _SavedTab _tab = _SavedTab.all;
  List<BookmarkItem> _items = const [];
  bool _hasMore = false;
  bool _loading = true;
  bool _loadingMore = false;
  String? _error;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _load(_tab, 0);
    });
  }

  Future<void> _load(_SavedTab tab, int offset) async {
    final id = ++_requestId;
    final append = offset > 0;
    setState(() {
      if (append) {
        _loadingMore = true;
      } else {
        _loading = true;
      }
      _error = null;
    });
    try {
      final page = await ref
          .read(bookmarksRepositoryProvider)
          .fetchBookmarks(
            type: _tabType(tab),
            page: offset ~/ _savedPageSize + 1,
            size: _savedPageSize,
          );
      if (!mounted || id != _requestId) return;
      final seen = {for (final item in _items) item.id};
      setState(() {
        _items = append
            ? [
                ..._items,
                ...page.items.where((item) => !seen.contains(item.id)),
              ]
            : page.items;
        _hasMore = page.page < page.pages;
      });
    } catch (error) {
      if (!mounted || id != _requestId || isCancelled(error)) return;
      setState(() {
        _error = apiErrorMessage(error, 'Failed to load saved items');
      });
    } finally {
      if (mounted && id == _requestId) {
        setState(() {
          _loading = false;
          _loadingMore = false;
        });
      }
    }
  }

  void _selectTab(_SavedTab tab) {
    setState(() {
      _tab = tab;
      _items = const [];
      _hasMore = false;
    });
    _load(tab, 0);
  }

  Future<void> _remove(BookmarkItem item) async {
    setState(() => _items = _items.where((i) => i.id != item.id).toList());
    try {
      await ref
          .read(bookmarksRepositoryProvider)
          .removeBookmark(item.targetType, item.targetId);
      if (!mounted) return;
      if (item.targetType == BookmarkTarget.habitTemplate) {
        ref.read(templateBookmarksProvider.notifier).clear();
      }
    } catch (error) {
      if (!mounted || isCancelled(error)) return;
      setState(() {
        if (!_items.any((i) => i.id == item.id)) {
          _items = [item, ..._items];
        }
        _error = 'Failed to remove bookmark';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: () => _load(_tab, 0),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              const UiPageHeader(title: 'Saved'),
              const SizedBox(height: 14),
              UiTabs(
                variant: UiTabsVariant.underline,
                compact: true,
                tabs: const [
                  UiTab(label: 'All'),
                  UiTab(label: 'Posts'),
                  UiTab(label: 'Templates'),
                ],
                selectedIndex: _tab.index,
                onChanged: (index) => _selectTab(_SavedTab.values[index]),
              ),
              const SizedBox(height: 14),
              _buildBody(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final ui = context.ui;
    if (_loading) {
      return const _Centered('Loading...');
    }
    if (_items.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ui.borderSubtle),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            FaIcon(FontAwesomeIcons.bookmark, size: 16, color: ui.textMuted),
            Text(
              _error ?? 'No saved items',
              textAlign: TextAlign.center,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.textMuted,
              ),
            ),
            if (_error != null)
              UiButton(
                label: 'Retry',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.xs,
                onPressed: () => _load(_tab, 0),
              ),
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        if (_error != null)
          Text(
            _error!,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.danger,
            ),
          ),
        for (final item in _items)
          _SavedRow(
            key: ValueKey(item.id),
            item: item,
            onRemove: () => _remove(item),
          ),
        if (_hasMore)
          Center(
            child: UiButton(
              label: 'Load more',
              variant: UiButtonVariant.outline,
              size: UiButtonSize.xs,
              loading: _loadingMore,
              onPressed: () => _load(_tab, _items.length),
            ),
          ),
      ],
    );
  }
}

class _SavedRow extends StatelessWidget {
  const _SavedRow({super.key, required this.item, required this.onRemove});

  final BookmarkItem item;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final isPost = item.targetType == BookmarkTarget.post;
    final link = isPost ? '/p/${item.targetId}' : '/h/${item.targetId}';
    final author = item.author;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Row(
        spacing: 12,
        children: [
          if (isPost && author != null)
            UserAvatar(
              username: author.username,
              name: author.name,
              src: author.avatarUrl,
              size: 28,
            )
          else
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: ui.surfaceOverlay,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: FaIcon(
                  FontAwesomeIcons.leaf,
                  size: 12,
                  color: ui.textMuted,
                ),
              ),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => context.push(link),
                  child: Text(
                    _rowTitle(item),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: uiTextStyle(
                      context,
                      fontSize: 14,
                      lineHeight: 20,
                      color: ui.text,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  (isPost ? author?.name : item.categoryName) ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 11,
                    lineHeight: 14,
                    color: ui.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Tooltip(
            message: 'Remove bookmark',
            child: UiPressable(
              onTap: onRemove,
              builder: (context, pressed) => Padding(
                padding: const EdgeInsets.all(6),
                child: FaIcon(
                  FontAwesomeIcons.trash,
                  size: 11,
                  color: pressed ? ui.danger : ui.textMuted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Centered extends StatelessWidget {
  const _Centered(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Text(
          text,
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: context.ui.textMuted,
          ),
        ),
      ),
    );
  }
}

String _rowTitle(BookmarkItem item) {
  final title = item.title;
  if (title != null && title.isNotEmpty) return title;
  final content = item.content;
  if (content != null && content.isNotEmpty) return _plainText(content);
  return 'Untitled';
}

String _plainText(String value) {
  return value
      .replaceAll(RegExp(r'```[\s\S]*?```'), ' ')
      .replaceAll(RegExp(r'[`*_>#~\[\]()!-]'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
