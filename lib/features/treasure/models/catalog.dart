import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';

part 'catalog.freezed.dart';
part 'catalog.g.dart';

@freezed
abstract class TreasureCatalog with _$TreasureCatalog {
  const factory TreasureCatalog({
    required List<ChestConfig> chests,
    required List<CatalogCard> cards,
  }) = _TreasureCatalog;

  factory TreasureCatalog.fromJson(Map<String, dynamic> json) =>
      _$TreasureCatalogFromJson(json);
}

@freezed
abstract class ChestConfig with _$ChestConfig {
  const factory ChestConfig({
    required ChestTier tier,
    @JsonKey(name: 'skin_cards') required int skinCards,
    @JsonKey(name: 'pet_cards') required int petCards,
  }) = _ChestConfig;

  factory ChestConfig.fromJson(Map<String, dynamic> json) =>
      _$ChestConfigFromJson(json);
}

@freezed
abstract class CatalogCard with _$CatalogCard {
  const factory CatalogCard({
    required String id,
    required String name,
    required String category,
    String? slot,
    @JsonKey(name: 'target_value') String? targetValue,
    @JsonKey(name: 'required_count') required int requiredCount,
  }) = _CatalogCard;

  factory CatalogCard.fromJson(Map<String, dynamic> json) =>
      _$CatalogCardFromJson(json);
}
