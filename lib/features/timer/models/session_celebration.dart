import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';

part 'session_celebration.freezed.dart';

@freezed
abstract class SessionCelebration with _$SessionCelebration {
  const factory SessionCelebration({
    required String habitName,
    required String formattedAmount,
    RewardSummary? rewards,
  }) = _SessionCelebration;
}
