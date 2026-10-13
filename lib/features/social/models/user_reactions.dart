import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_reactions.freezed.dart';
part 'user_reactions.g.dart';

@freezed
abstract class UserReactions with _$UserReactions {
  const factory UserReactions({
    @Default(false) bool fire,
    @Default(false) bool clap,
    @Default(false) bool rocket,
    @Default(false) bool inspired,
  }) = _UserReactions;

  factory UserReactions.fromJson(Map<String, dynamic> json) =>
      _$UserReactionsFromJson(json);
}
