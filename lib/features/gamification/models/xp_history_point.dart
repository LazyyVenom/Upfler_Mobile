import 'package:freezed_annotation/freezed_annotation.dart';

part 'xp_history_point.freezed.dart';
part 'xp_history_point.g.dart';

@freezed
abstract class XpHistoryPoint with _$XpHistoryPoint {
  const factory XpHistoryPoint({required String date, required int xp}) =
      _XpHistoryPoint;

  factory XpHistoryPoint.fromJson(Map<String, dynamic> json) =>
      _$XpHistoryPointFromJson(json);
}
