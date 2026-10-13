import 'package:json_annotation/json_annotation.dart';

enum AccentColor {
  @JsonValue('zinc')
  zinc,
  @JsonValue('indigo')
  indigo,
  @JsonValue('violet')
  violet,
  @JsonValue('blue')
  blue,
  @JsonValue('cyan')
  cyan,
  @JsonValue('emerald')
  emerald,
  @JsonValue('amber')
  amber,
  @JsonValue('rose')
  rose,
}

enum UserTheme {
  @JsonValue('light')
  light,
  @JsonValue('dark')
  dark,
  @JsonValue('system')
  system,
}

enum SocialPlatform {
  @JsonValue('GITHUB')
  github,
  @JsonValue('TWITTER')
  twitter,
  @JsonValue('LINKEDIN')
  linkedin,
  @JsonValue('WEBSITE')
  website,
}
