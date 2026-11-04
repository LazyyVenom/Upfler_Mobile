const _reservedUsernames = {'me', 'suggested', 'profile', 'interests'};
final _usernamePattern = RegExp(r'^[a-z0-9_]+$');

String? validateUsername(String value) {
  final normalized = value.trim().toLowerCase();
  if (normalized.isEmpty) return 'Username is required';
  if (normalized.length < 3) return 'Username must be at least 3 characters';
  if (normalized.length > 25) return 'Username must be 25 characters or fewer';
  if (!_usernamePattern.hasMatch(normalized)) {
    return 'Username can only contain letters, numbers, and underscores';
  }
  if (_reservedUsernames.contains(normalized) ||
      normalized.startsWith('deleted_')) {
    return 'Username is reserved';
  }
  return null;
}

String? validateLoginIdentifier(String value) {
  if (value.trim().isEmpty) return 'Username or email is required';
  return null;
}

String? validateLoginPassword(String value) {
  if (value.isEmpty) return 'Password is required';
  return null;
}
