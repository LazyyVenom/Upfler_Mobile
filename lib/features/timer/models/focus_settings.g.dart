// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FocusSettings _$FocusSettingsFromJson(Map<String, dynamic> json) =>
    _FocusSettings(
      focusMinutes: (json['focus_minutes'] as num).toInt(),
      shortBreakMinutes: (json['short_break_minutes'] as num).toInt(),
      longBreakMinutes: (json['long_break_minutes'] as num).toInt(),
      longBreakInterval: (json['long_break_interval'] as num).toInt(),
      autoLog: json['auto_log'] as bool,
      defaultTemplateId: json['default_template_id'] as String?,
    );

Map<String, dynamic> _$FocusSettingsToJson(_FocusSettings instance) =>
    <String, dynamic>{
      'focus_minutes': instance.focusMinutes,
      'short_break_minutes': instance.shortBreakMinutes,
      'long_break_minutes': instance.longBreakMinutes,
      'long_break_interval': instance.longBreakInterval,
      'auto_log': instance.autoLog,
      'default_template_id': instance.defaultTemplateId,
    };
