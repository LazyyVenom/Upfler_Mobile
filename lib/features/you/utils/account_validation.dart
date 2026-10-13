const _reservedUsernames = {'me', 'suggested', 'profile', 'interests'};
final _usernamePattern = RegExp(r'^[a-z0-9_]+$');

String? validateUsername(String value) {
  final username = value.trim().toLowerCase();
  if (username.isEmpty) {
    return 'Username is required';
  }
  if (username.length < 3) {
    return 'Username must be at least 3 characters';
  }
  if (username.length > 25) {
    return 'Username must be 25 characters or fewer';
  }
  if (!_usernamePattern.hasMatch(username)) {
    return 'Username can only contain letters, numbers, and underscores';
  }
  if (_reservedUsernames.contains(username) ||
      username.startsWith('deleted_')) {
    return 'Username is reserved';
  }
  return null;
}

String? validateFirstName(String value) {
  final name = value.trim();
  if (name.isEmpty) {
    return 'First name is required';
  }
  if (name.length > 50) {
    return 'First name must be 50 characters or fewer';
  }
  return null;
}

String? validateLastName(String value) {
  if (value.trim().length > 50) {
    return 'Last name must be 50 characters or fewer';
  }
  return null;
}

String? validateNewPassword(String value) {
  if (value.length < 8) {
    return 'New password must be at least 8 characters';
  }
  return null;
}
