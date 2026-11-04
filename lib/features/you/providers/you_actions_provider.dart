import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/models/account_enums.dart';
import 'package:upfler_mobile/features/profile/models/password_change.dart';
import 'package:upfler_mobile/features/profile/models/social_profile_item.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/profile/models/user_patch.dart';
import 'package:upfler_mobile/features/you/models/profile_draft.dart';
import 'package:upfler_mobile/features/you/providers/interests_provider.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

String? _nullIfBlank(String value) {
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

class YouActions {
  YouActions(this._ref);

  final Ref _ref;

  ProfileRepository get _profile => _ref.read(profileRepositoryProvider);

  void _applyUser(UserMe user) {
    _ref.read(sessionProvider.notifier).updateUser(user);
  }

  bool _sameAccount(String? email) =>
      _ref.mounted && _ref.read(currentUserProvider)?.email == email;

  Future<void> saveProfile({
    required UserMe current,
    required ProfileDraft draft,
    required List<SocialProfileItem> social,
  }) async {
    final fields = <String, Object?>{
      'first_name': draft.firstName.trim(),
      'last_name': _nullIfBlank(draft.lastName),
      'bio': _nullIfBlank(draft.bio),
    };
    final username = draft.username.trim().toLowerCase();
    if (username != (current.username ?? '').toLowerCase()) {
      fields['username'] = username;
    }
    if (draft.countryCode != current.countryCode) {
      fields['country_code'] = draft.countryCode;
    }
    if (draft.timezone.isNotEmpty && draft.timezone != current.timezone) {
      fields['timezone'] = draft.timezone;
    }
    final account = _ref.read(currentUserProvider)?.email;
    final updated = await _profile.updateMeFields(fields);
    if (!_sameAccount(account)) return;
    _applyUser(updated);
    final saved = await _profile.updateSocialProfiles(social);
    if (!_sameAccount(account)) return;
    _applyUser(
      (_ref.read(currentUserProvider) ?? updated).copyWith(
        socialProfiles: saved,
      ),
    );
    await _ref.read(interestsProvider.notifier).commit();
  }

  Future<void> saveTimezone(String timezone) async {
    final account = _ref.read(currentUserProvider)?.email;
    final updated = await _profile.updateMeFields({'timezone': timezone});
    if (!_sameAccount(account)) return;
    _applyUser(updated);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final previous = _ref.read(themeControllerProvider).mode;
    if (mode == previous) {
      return;
    }
    _ref.read(themeControllerProvider.notifier).setMode(mode);
    await persistThemeMode(mode, previous: previous);
  }

  Future<void> persistThemeMode(
    ThemeMode mode, {
    required ThemeMode previous,
  }) async {
    if (mode == previous) {
      return;
    }
    final controller = _ref.read(themeControllerProvider.notifier);
    final account = _ref.read(currentUserProvider)?.email;
    try {
      final user = await _profile.updateMe(
        UserPatch(
          theme: mode == ThemeMode.dark ? UserTheme.dark : UserTheme.light,
        ),
      );
      if (!_sameAccount(account)) return;
      _applyUser(user);
    } on Object {
      if (!_ref.mounted) rethrow;
      if (_ref.read(themeControllerProvider).mode != mode) {
        return;
      }
      controller.setMode(previous);
      rethrow;
    }
  }

  Future<void> setAccent(AccentId accent) async {
    final previous = _ref.read(themeControllerProvider).accent;
    if (accent == previous) {
      return;
    }
    _ref.read(themeControllerProvider.notifier).setAccent(accent);
    await persistAccent(accent, previous: previous);
  }

  Future<void> persistAccent(
    AccentId accent, {
    required AccentId previous,
  }) async {
    if (accent == previous) {
      return;
    }
    final controller = _ref.read(themeControllerProvider.notifier);
    final account = _ref.read(currentUserProvider)?.email;
    try {
      final user = await _profile.updateMe(
        UserPatch(accentColor: AccentColor.values.byName(accent.name)),
      );
      if (!_sameAccount(account)) return;
      _applyUser(user);
    } on Object {
      if (!_ref.mounted) rethrow;
      if (_ref.read(themeControllerProvider).accent != accent) {
        return;
      }
      controller.setAccent(previous);
      rethrow;
    }
  }

  Future<void> changePassword({
    required bool hasPassword,
    String? currentPassword,
    required String newPassword,
  }) async {
    final token = await _profile.changePassword(
      PasswordChange(
        currentPassword: hasPassword ? currentPassword : null,
        newPassword: newPassword,
      ),
    );
    final session = _ref.read(sessionProvider.notifier);
    if (token == null) {
      await session.logout();
      return;
    }
    await session.applyTokens(token);
  }

  Future<void> deleteAccount({String? password}) {
    return _profile.deleteMe(password: password);
  }

  Future<void> logout() {
    return _ref.read(sessionProvider.notifier).logout();
  }
}

final youActionsProvider = Provider<YouActions>((ref) => YouActions(ref));
