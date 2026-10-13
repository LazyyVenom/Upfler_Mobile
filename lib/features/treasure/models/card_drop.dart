import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_drop.freezed.dart';
part 'card_drop.g.dart';

@freezed
abstract class CardDrop with _$CardDrop {
  const factory CardDrop({
    @JsonKey(name: 'card_id') required String cardId,
    required int count,
    @JsonKey(name: 'is_new_unlock') required bool isNewUnlock,
  }) = _CardDrop;

  factory CardDrop.fromJson(Map<String, dynamic> json) =>
      _$CardDropFromJson(json);
}
