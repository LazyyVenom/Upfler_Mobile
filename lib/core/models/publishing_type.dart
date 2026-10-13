import 'package:json_annotation/json_annotation.dart';

enum PublishingType {
  @JsonValue('PRIVATE')
  private,
  @JsonValue('PUBLIC')
  public,
  @JsonValue('FRIENDS')
  friends,
}
