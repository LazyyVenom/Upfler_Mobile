import 'package:json_annotation/json_annotation.dart';

enum UnitPosition {
  @JsonValue('prefix')
  prefix,
  @JsonValue('suffix')
  suffix,
}
