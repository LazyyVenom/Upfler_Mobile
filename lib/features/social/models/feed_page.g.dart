// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedPage _$FeedPageFromJson(Map<String, dynamic> json) => _FeedPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => FeedPost.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$FeedPageToJson(_FeedPage instance) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
};
