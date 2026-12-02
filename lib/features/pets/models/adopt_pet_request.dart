import 'package:freezed_annotation/freezed_annotation.dart';

part 'adopt_pet_request.freezed.dart';
part 'adopt_pet_request.g.dart';

@freezed
abstract class AdoptPetRequest with _$AdoptPetRequest {
  const factory AdoptPetRequest({
    @JsonKey(name: 'species_id') required String speciesId,
    @JsonKey(includeIfNull: false) String? nickname,
  }) = _AdoptPetRequest;

  factory AdoptPetRequest.fromJson(Map<String, dynamic> json) =>
      _$AdoptPetRequestFromJson(json);
}
