import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/near/data/near_repository.dart';
import 'package:upfler_mobile/features/near/models/near.dart';
import 'package:upfler_mobile/features/profile/data/follow_repository.dart';

class NearSettingsController extends AsyncNotifier<NearSettings> {
  NearRepository get _repository => ref.read(nearRepositoryProvider);

  @override
  Future<NearSettings> build() async {
    ref.watch(currentUsernameProvider);
    return _repository.fetchSettings();
  }

  bool _stillSignedInAs(String? viewer) =>
      ref.mounted && ref.read(currentUsernameProvider) == viewer;

  Future<void> turnOn({required City city, String? birthDate}) async {
    final viewer = ref.read(currentUsernameProvider);
    final saved = await _repository.turnOn(
      cityId: city.id,
      birthDate: birthDate,
    );
    if (!_stillSignedInAs(viewer)) return;
    state = AsyncData(saved);
    ref.invalidate(nearHabitCountProvider);
  }

  Future<void> turnOff() async {
    final viewer = ref.read(currentUsernameProvider);
    await _repository.turnOff();
    final current = state.value;
    if (_stillSignedInAs(viewer) && current != null) {
      state = AsyncData(current.turnedOff());
      ref.invalidate(nearHabitCountProvider);
    }
  }
}

final nearSettingsProvider =
    AsyncNotifierProvider.autoDispose<NearSettingsController, NearSettings>(
      NearSettingsController.new,
      retry: (_, _) => null,
    );

class NearPeopleController extends AsyncNotifier<NearPeople> {
  NearPeopleController(this.habitId);

  final String? habitId;

  @override
  Future<NearPeople> build() async {
    ref.watch(currentUsernameProvider);
    ref.watch(
      nearSettingsProvider.select((settings) => settings.value?.city?.id),
    );
    return ref.read(nearRepositoryProvider).fetchPeople(habitId: habitId);
  }

  bool _stillSignedInAs(String? viewer) =>
      ref.mounted && ref.read(currentUsernameProvider) == viewer;

  Future<void> toggleFollow(String username) async {
    final person = state.value?.find(username);
    if (person == null) return;
    final viewer = ref.read(currentUsernameProvider);
    final follow = !person.youFollow;
    final follows = ref.read(followRepositoryProvider);
    _setFollowing(username, follow);
    try {
      await (follow ? follows.follow(username) : follows.unfollow(username));
      ref.track(
        follow ? AnalyticsEvents.userFollowed : AnalyticsEvents.userUnfollowed,
        {AnalyticsProps.source: FollowSources.near},
      );
    } catch (_) {
      if (_stillSignedInAs(viewer)) _setFollowing(username, !follow);
      rethrow;
    }
  }

  void _setFollowing(String username, bool value) {
    final latest = state.value;
    if (latest == null) return;
    state = AsyncData(latest.withFollowing(username, value));
  }
}

final nearPeopleProvider = AsyncNotifierProvider.autoDispose
    .family<NearPeopleController, NearPeople, String?>(
      NearPeopleController.new,
      retry: (_, _) => null,
    );

final nearHabitCountProvider = FutureProvider.autoDispose
    .family<NearHabitCount, String>((ref, templateId) {
      ref.watch(currentUsernameProvider);
      return ref.read(nearRepositoryProvider).countForHabit(templateId);
    }, retry: (_, _) => null);
