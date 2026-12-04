import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_item.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_target.dart';
import 'package:upfler_mobile/features/bookmarks/providers/template_bookmarks_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_swipe_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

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
  final _drag = ValueNotifier<double>(0);
  _SavedTab _tab = _SavedTab.all;
  List<BookmarkItem> _items = const [];
  bool _hasMore = false;
  bool _loading = true;
  bool _loadingMore = false;
  String? _error;
  Object? _loadError;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _load(_tab, 0);
    });
  }

  @override
  void dispose() {
    _drag.dispose();
    super.dispose();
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
      _loadError = null;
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
        _loadError = error;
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
    return UiPage(
      appBar: const UiAppBar(title: 'Saved'),
      onRefresh: () => _load(_tab, 0),
      body: UiSwipeTabs(
        index: _tab.index,
        count: _SavedTab.values.length,
        drag: _drag,
        onChanged: (index) => _selectTab(_SavedTab.values[index]),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            UiSpace.s4,
            UiSpace.s2,
            UiSpace.s4,
            UiSpace.s6,
          ),
          children: [
            UiTabs(
              tabs: const [
                UiTab(label: 'All'),
                UiTab(label: 'Posts'),
                UiTab(label: 'Templates'),
              ],
              selectedIndex: _tab.index,
              drag: _drag,
              onChanged: (index) => _selectTab(_SavedTab.values[index]),
              variant: UiTabsVariant.segmented,
            ),
            const SizedBox(height: UiSpace.s4),
            UiSwipeSlide(child: _buildBody(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final ui = context.ui;
    if (_loading) {
      return const UiSkeletonList(rows: 5);
    }
    final loadError = _loadError;
    if (_items.isEmpty && loadError != null) {
      return UiFailureInline(error: loadError, onRetry: () => _load(_tab, 0));
    }
    if (_items.isEmpty) {
      return UiEmptyState(
        message: _error ?? 'Nothing saved yet',
        description: _error == null
            ? 'Tap the bookmark on a post or template to keep it here.'
            : null,
        icon: _error == null
            ? FontAwesomeIcons.bookmark
            : FontAwesomeIcons.triangleExclamation,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s2,
      children: [
        if (_error != null)
          UiText(_error!, size: UiTextSize.xs, color: ui.danger),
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
    final link = tabPath(
      context,
      isPost ? 'posts/${item.targetId}' : 'habits/${item.targetId}',
    );
    final author = item.author;
    final authorPath = author == null
        ? null
        : tabPath(context, 'users/${author.username}');
    return Container(
      padding: const EdgeInsets.all(UiSpace.s3),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border),
      ),
      child: Row(
        spacing: UiSpace.s3,
        children: [
          if (isPost && author != null)
            UserAvatar(
              username: author.username,
              name: author.name,
              src: author.avatarUrl,
              size: 28,
              onTap: () => context.push(authorPath!),
            )
          else
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: ui.surfaceOverlay,
                borderRadius: UiRadius.brLg,
              ),
              child: Center(
                child: FaIcon(
                  FontAwesomeIcons.leaf,
                  size: UiIconSize.sm,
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
                  child: UiText(
                    _rowTitle(item),
                    size: UiTextSize.sm,
                    weight: UiWeight.semibold,
                    color: ui.text,
                    maxLines: 1,
                  ),
                ),
                GestureDetector(
                  onTap: isPost && authorPath != null
                      ? () => context.push(authorPath)
                      : null,
                  child: UiText(
                    (isPost ? author?.name : item.categoryName) ?? '',
                    size: UiTextSize.s11,
                    color: ui.textMuted,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ),
          Tooltip(
            message: 'Remove bookmark',
            child: UiIconButton(
              icon: const FaIcon(
                FontAwesomeIcons.trash,
                size: UiIconSize.compact,
              ),
              semanticLabel: 'Remove bookmark',
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.xs,
              onPressed: onRemove,
            ),
          ),
        ],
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
