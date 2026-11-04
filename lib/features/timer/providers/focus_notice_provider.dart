import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/timer/models/focus_notice.dart';

class FocusNotices extends Notifier<List<FocusNotice>> {
  int _nextId = 0;

  @override
  List<FocusNotice> build() => const [];

  void push(String text, {FaIconData? icon}) {
    _nextId++;
    state = [...state, FocusNotice(id: _nextId, text: text, icon: icon)];
  }

  void pushRewards(RewardSummary rewards) {
    _nextId++;
    state = [...state, FocusNotice(id: _nextId, rewards: rewards)];
  }

  void consume() {
    state = const [];
  }
}

final focusNoticesProvider = NotifierProvider<FocusNotices, List<FocusNotice>>(
  FocusNotices.new,
);
