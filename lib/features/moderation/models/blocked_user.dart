import 'package:flutter/foundation.dart';

@immutable
class BlockedUser {
  const BlockedUser({
    required this.username,
    required this.name,
    required this.avatarUrl,
    required this.blockedAt,
  });

  factory BlockedUser.fromJson(Map<String, dynamic> json) => BlockedUser(
    username: json['username'] as String,
    name: json['name'] as String,
    avatarUrl: json['avatar_url'] as String?,
    blockedAt: DateTime.parse(json['blocked_at'] as String),
  );

  final String username;
  final String name;
  final String? avatarUrl;
  final DateTime blockedAt;
}
