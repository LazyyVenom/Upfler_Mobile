import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_settings.dart';
import 'package:upfler_mobile/features/timer/models/focus_stats.dart';

part 'focus_sessions_state.freezed.dart';

@freezed
abstract class FocusSessionsState with _$FocusSessionsState {
  const factory FocusSessionsState({
    @Default(<FocusSessionResponse>[]) List<FocusSessionResponse> sessions,
    FocusSettings? settings,
    FocusStats? stats,
    @Default(<FocusSessionCreate>[]) List<FocusSessionCreate> pending,
    @Default(false) bool loading,
    String? sessionsError,
    @Default(false) bool statsLoading,
    String? statsError,
  }) = _FocusSessionsState;
}
