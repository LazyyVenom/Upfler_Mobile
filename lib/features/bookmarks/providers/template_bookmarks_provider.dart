import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_target.dart';

const _pageSize = 100;

class TemplateBookmarksState {
  const TemplateBookmarksState({this.ids = const {}, this.loaded = false});

  final Set<String> ids;
  final bool loaded;

  bool isSaved(String templateId) => ids.contains(templateId);
}

class TemplateBookmarksNotifier extends Notifier<TemplateBookmarksState> {
  Future<void>? _loading;
  int _epoch = 0;
  final Set<String> _pending = {};
  final Map<String, bool> _touchedDuringLoad = {};

  @override
  TemplateBookmarksState build() {
    ref.watch(currentUsernameProvider);
    _reset();
    return const TemplateBookmarksState();
  }

  void _reset() {
    _epoch++;
    _loading = null;
    _pending.clear();
    _touchedDuringLoad.clear();
  }

  Future<void> load() async {
    if (state.loaded) return;
    _loading ??= _fetchAll();
    await _loading;
  }

  Future<void> _fetchAll() async {
    final epoch = _epoch;
    _touchedDuringLoad.clear();
    try {
      final ids = await _allTemplateIds();
      if (epoch != _epoch) return;
      _touchedDuringLoad.forEach((id, saved) {
        if (saved) {
          ids.add(id);
        } else {
          ids.remove(id);
        }
      });
      _touchedDuringLoad.clear();
      state = TemplateBookmarksState(ids: ids, loaded: true);
    } catch (_) {
      return;
    } finally {
      if (epoch == _epoch) _loading = null;
    }
  }

  Future<Set<String>> _allTemplateIds() async {
    final repository = ref.read(bookmarksRepositoryProvider);
    final ids = <String>{};
    var page = 1;
    var pages = 1;
    do {
      final result = await repository.fetchBookmarks(
        type: BookmarkTarget.habitTemplate,
        page: page,
        size: _pageSize,
      );
      ids.addAll(result.items.map((item) => item.targetId));
      pages = result.pages;
      page++;
    } while (page <= pages);
    return ids;
  }

  Future<void> toggle(String templateId) async {
    if (_pending.contains(templateId)) return;
    _pending.add(templateId);
    final wasSaved = state.isSaved(templateId);
    final startEpoch = _epoch;
    void apply(bool saved) {
      if (_loading != null) _touchedDuringLoad[templateId] = saved;
      final ids = {...state.ids};
      if (saved) {
        ids.add(templateId);
      } else {
        ids.remove(templateId);
      }
      state = TemplateBookmarksState(ids: ids, loaded: state.loaded);
    }

    apply(!wasSaved);
    final repository = ref.read(bookmarksRepositoryProvider);
    try {
      if (wasSaved) {
        await repository.removeBookmark(
          BookmarkTarget.habitTemplate,
          templateId,
        );
      } else {
        await repository.addBookmark(BookmarkTarget.habitTemplate, templateId);
      }
    } catch (_) {
      if (startEpoch == _epoch) apply(wasSaved);
      rethrow;
    } finally {
      if (startEpoch == _epoch) _pending.remove(templateId);
    }
  }

  void clear() {
    _reset();
    state = const TemplateBookmarksState();
  }
}

final templateBookmarksProvider =
    NotifierProvider<TemplateBookmarksNotifier, TemplateBookmarksState>(
      TemplateBookmarksNotifier.new,
    );
