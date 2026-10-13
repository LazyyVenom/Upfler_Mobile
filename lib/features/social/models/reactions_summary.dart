import 'package:freezed_annotation/freezed_annotation.dart';

part 'reactions_summary.freezed.dart';
part 'reactions_summary.g.dart';

@freezed
abstract class ReactionsSummary with _$ReactionsSummary {
  const factory ReactionsSummary({
    @Default(0) int fire,
    @Default(0) int clap,
    @Default(0) int rocket,
    @Default(0) int inspired,
  }) = _ReactionsSummary;

  factory ReactionsSummary.fromJson(Map<String, dynamic> json) =>
      _$ReactionsSummaryFromJson(json);
}
