import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/notifications/data/notifications_repository.dart';
import 'package:upfler_mobile/features/notifications/models/notification_filter.dart';
import 'package:upfler_mobile/features/notifications/models/notification_response.dart';
import 'package:upfler_mobile/features/notifications/providers/notifications_state.dart';
import 'package:upfler_mobile/features/notifications/providers/unread_count_provider.dart';

const notificationsPageSize = 20;

class NotificationsController extends Notifier<NotificationsState> {
  int _requestId = 0;

  @override
  NotificationsState build() {
    ref.watch(currentUsernameProvider);
    return const NotificationsState();
  }

  Future<void> reload() => _load(reset: true);

  bool _stillSignedInAs(String? username) =>
      ref.mounted && ref.read(currentUsernameProvider) == username;

  Future<void> loadMore() => _load();

  void setFilter(NotificationFilter filter) {
    if (filter == state.filter) {
      return;
    }
    state = state.copyWith(
      filter: filter,
      items: const [],
      page: 0,
      hasMore: false,
      loading: false,
      error: null,
    );
    unawaited(reload());
  }

  Future<bool> markRead(String id, {required bool read}) async {
    final target = _find(id);
    if (target == null || target.read == read) {
      return true;
    }
    final username = ref.read(currentUsernameProvider);
    _patchItem(id, (n) => n.copyWith(read: read));
    _shiftUnread(read ? -1 : 1);
    try {
      await ref.read(notificationsRepositoryProvider).setRead(id, read: read);
      return true;
    } on Object {
      if (!_stillSignedInAs(username)) {
        return false;
      }
      _patchItem(id, (n) => n.copyWith(read: !read));
      _shiftUnread(read ? 1 : -1);
      return false;
    } finally {
      await _syncUnread();
    }
  }

  Future<void> markAllRead() async {
    final unreadIds = {
      for (final n in state.items)
        if (!n.read) n.id,
    };
    final username = ref.read(currentUsernameProvider);
    final previousCount = ref.read(unreadCountProvider).value;
    state = state.copyWith(
      items: [for (final n in state.items) n.read ? n : n.copyWith(read: true)],
    );
    _setUnread(0);
    try {
      await ref.read(notificationsRepositoryProvider).markAllRead();
    } on Object {
      if (!_stillSignedInAs(username)) {
        return;
      }
      state = state.copyWith(
        items: [
          for (final n in state.items)
            unreadIds.contains(n.id) ? n.copyWith(read: false) : n,
        ],
      );
      if (previousCount != null) {
        _setUnread(previousCount);
      }
    } finally {
      await _syncUnread();
    }
  }

  Future<bool> remove(String id) async {
    final index = state.items.indexWhere((n) => n.id == id);
    if (index == -1) {
      return true;
    }
    final target = state.items[index];
    final username = ref.read(currentUsernameProvider);
    state = state.copyWith(
      items: state.items.where((n) => n.id != id).toList(),
    );
    if (!target.read) {
      _shiftUnread(-1);
    }
    try {
      await ref.read(notificationsRepositoryProvider).deleteNotification(id);
      return true;
    } on Object {
      if (!_stillSignedInAs(username)) {
        return false;
      }
      final restored = [...state.items];
      if (!restored.any((n) => n.id == id)) {
        restored.insert(math.min(index, restored.length), target);
        state = state.copyWith(items: restored);
      }
      if (!target.read) {
        _shiftUnread(1);
      }
      return false;
    } finally {
      await _syncUnread();
    }
  }

  Future<void> _load({bool reset = false}) async {
    final current = state;
    if (!reset && (!current.hasMore || current.loading)) {
      return;
    }
    final id = ++_requestId;
    final username = ref.read(currentUsernameProvider);
    final filter = current.filter;
    final page = reset ? 1 : current.page + 1;
    state = state.copyWith(loading: true, error: null);
    try {
      final res = await ref
          .read(notificationsRepositoryProvider)
          .fetchNotifications(
            category: filter.category,
            unreadOnly: filter.unreadOnly,
            page: page,
            size: notificationsPageSize,
          );
      if (id != _requestId || state.filter != filter) {
        return;
      }
      if (!_stillSignedInAs(username)) {
        return;
      }
      final base = reset ? <NotificationResponse>[] : state.items;
      final seen = base.map((n) => n.id).toSet();
      final incoming = res.items.where((n) => seen.add(n.id));
      state = state.copyWith(
        items: [...base, ...incoming],
        page: page,
        hasMore: page < res.pages,
        loading: false,
        error: null,
      );
    } on Object catch (error) {
      if (id != _requestId || !_stillSignedInAs(username)) {
        return;
      }
      state = state.copyWith(
        loading: false,
        error: isCancelled(error)
            ? state.error
            : apiErrorMessage(error, 'Failed to load notifications'),
      );
    }
  }

  NotificationResponse? _find(String id) {
    for (final n in state.items) {
      if (n.id == id) {
        return n;
      }
    }
    return null;
  }

  void _patchItem(
    String id,
    NotificationResponse Function(NotificationResponse) transform,
  ) {
    state = state.copyWith(
      items: [for (final n in state.items) n.id == id ? transform(n) : n],
    );
  }

  void _shiftUnread(int delta) {
    final count = ref.read(unreadCountProvider).value;
    if (count != null) {
      _setUnread(math.max(0, count + delta));
    }
  }

  void _setUnread(int count) =>
      ref.read(unreadCountProvider.notifier).set(count);

  Future<void> _syncUnread() =>
      ref.read(unreadCountProvider.notifier).refresh();
}

final notificationsProvider =
    NotifierProvider<NotificationsController, NotificationsState>(
      NotificationsController.new,
    );
