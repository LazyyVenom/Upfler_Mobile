import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet_quote.freezed.dart';
part 'pet_quote.g.dart';

@freezed
abstract class Quote with _$Quote {
  const factory Quote({
    required String id,
    required String text,
    String? author,
    @Default('GENERAL') String category,
  }) = _Quote;

  factory Quote.fromJson(Map<String, dynamic> json) => _$QuoteFromJson(json);
}

@freezed
abstract class QuotePet with _$QuotePet {
  const factory QuotePet({
    required String id,
    required String nickname,
    @JsonKey(name: 'species_id') required String speciesId,
    required int level,
  }) = _QuotePet;

  factory QuotePet.fromJson(Map<String, dynamic> json) =>
      _$QuotePetFromJson(json);
}

@freezed
abstract class PetQuote with _$PetQuote {
  const factory PetQuote({Quote? quote, QuotePet? pet}) = _PetQuote;

  factory PetQuote.fromJson(Map<String, dynamic> json) =>
      _$PetQuoteFromJson(json);
}
