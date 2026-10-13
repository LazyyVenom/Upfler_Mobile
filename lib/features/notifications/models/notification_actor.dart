import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_actor.freezed.dart';
part 'notification_actor.g.dart';

@freezed
abstract class NotificationActor with _$NotificationActor {
  const factory NotificationActor({
    required String username,
    required String name,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
  }) = _NotificationActor;

  factory NotificationActor.fromJson(Map<String, dynamic> json) =>
      _$NotificationActorFromJson(json);
}
