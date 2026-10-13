import 'package:freezed_annotation/freezed_annotation.dart';

part 'rename_pet_request.freezed.dart';
part 'rename_pet_request.g.dart';

@freezed
abstract class RenamePetRequest with _$RenamePetRequest {
  const factory RenamePetRequest({required String nickname}) =
      _RenamePetRequest;

  factory RenamePetRequest.fromJson(Map<String, dynamic> json) =>
      _$RenamePetRequestFromJson(json);
}
