import 'package:freezed_annotation/freezed_annotation.dart';

part 'focus_settings.freezed.dart';
part 'focus_settings.g.dart';

@freezed
abstract class FocusSettings with _$FocusSettings {
  const factory FocusSettings({
    @JsonKey(name: 'focus_minutes') required int focusMinutes,
    @JsonKey(name: 'short_break_minutes') required int shortBreakMinutes,
    @JsonKey(name: 'long_break_minutes') required int longBreakMinutes,
    @JsonKey(name: 'long_break_interval') required int longBreakInterval,
    @JsonKey(name: 'auto_log') required bool autoLog,
    @JsonKey(name: 'default_template_id') String? defaultTemplateId,
  }) = _FocusSettings;

  factory FocusSettings.fromJson(Map<String, dynamic> json) =>
      _$FocusSettingsFromJson(json);
}
