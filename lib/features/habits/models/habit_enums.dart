import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum HabitLogStatus { complete, incomplete, skipped }

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum LogMode { set, increment }

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum TargetType { daily, weekly, monthly }

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum HabitType { positive, negative, neutral }

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum PublishingType { private, public, friends }
