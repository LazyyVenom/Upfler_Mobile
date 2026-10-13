import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum ChestTier { wooden, iron, gold }

extension ChestTierLabel on ChestTier {
  String get chestName => switch (this) {
    ChestTier.wooden => 'Wooden Chest',
    ChestTier.iron => 'Iron Chest',
    ChestTier.gold => 'Gold Chest',
  };
}
