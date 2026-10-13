import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';

part 'daily_claim.freezed.dart';
part 'daily_claim.g.dart';

@freezed
abstract class DailyClaim with _$DailyClaim {
  const factory DailyClaim({required ChestTier tier}) = _DailyClaim;

  factory DailyClaim.fromJson(Map<String, dynamic> json) =>
      _$DailyClaimFromJson(json);
}
