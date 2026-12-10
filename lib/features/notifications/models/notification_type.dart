import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.screamingSnake)
enum NotificationType { follow, reaction, comment, mention, levelUp, system }
