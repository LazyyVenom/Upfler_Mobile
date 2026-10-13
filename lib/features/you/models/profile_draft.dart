import 'package:flutter/foundation.dart';

@immutable
class ProfileDraft {
  const ProfileDraft({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.bio,
    required this.countryCode,
    required this.timezone,
  });

  final String firstName;
  final String lastName;
  final String username;
  final String bio;
  final String? countryCode;
  final String timezone;
}
