import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum BookmarkTarget { post, habitTemplate }

extension BookmarkTargetWire on BookmarkTarget {
  String get wire => switch (this) {
    BookmarkTarget.post => 'POST',
    BookmarkTarget.habitTemplate => 'HABIT_TEMPLATE',
  };
}
