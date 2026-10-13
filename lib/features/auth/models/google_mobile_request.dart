import 'package:freezed_annotation/freezed_annotation.dart';

part 'google_mobile_request.freezed.dart';
part 'google_mobile_request.g.dart';

@freezed
abstract class GoogleMobileRequest with _$GoogleMobileRequest {
  const factory GoogleMobileRequest({
    @JsonKey(name: 'id_token') required String idToken,
  }) = _GoogleMobileRequest;

  factory GoogleMobileRequest.fromJson(Map<String, dynamic> json) =>
      _$GoogleMobileRequestFromJson(json);
}
