import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/treasure/models/card_drop.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';

part 'chest_opening.freezed.dart';
part 'chest_opening.g.dart';

@freezed
abstract class ChestOpening with _$ChestOpening {
  const factory ChestOpening({
    required String id,
    required ChestTier tier,
    required List<CardDrop> drops,
    @JsonKey(name: 'opened_at') required DateTime openedAt,
  }) = _ChestOpening;

  factory ChestOpening.fromJson(Map<String, dynamic> json) =>
      _$ChestOpeningFromJson(json);
}
