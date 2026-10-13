import 'dart:convert';

const _reservedUsernames = {'me', 'suggested', 'profile', 'interests'};
final _usernamePattern = RegExp(r'^[a-z0-9_]+$');
final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

enum SignupField {
  firstName,
  lastName,
  username,
  email,
  password,
  confirmPassword,
}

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

String? validateSignupField(
  SignupField field,
  String value, {
  String password = '',
}) {
  return switch (field) {
    SignupField.firstName => _firstName(value),
    SignupField.lastName => _lastName(value),
    SignupField.username => validateUsername(value),
    SignupField.email => _email(value),
    SignupField.password => _password(value),
    SignupField.confirmPassword => _confirmPassword(value, password),
  };
}

String? validateLoginIdentifier(String value) {
  if (value.trim().isEmpty) return 'Username or email is required';
  return null;
}

String? validateLoginPassword(String value) {
  if (value.isEmpty) return 'Password is required';
  return null;
}

String? _firstName(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) return 'First name is required';
  if (trimmed.length > 50) return 'First name must be 50 characters or fewer';
  return null;
}

String? _lastName(String value) {
  if (value.trim().length > 50) {
    return 'Last name must be 50 characters or fewer';
  }
  return null;
}

String? _email(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) return 'Email is required';
  if (!_emailPattern.hasMatch(trimmed)) return 'Enter a valid email address';
  return null;
}

String? _password(String value) {
  if (value.isEmpty) return 'Password is required';
  if (value.length < 8) return 'Password must be at least 8 characters';
  if (utf8.encode(value).length > 72) return 'Password is too long';
  if (!value.contains(RegExp('[A-Z]'))) {
    return 'Password must contain at least one uppercase letter';
  }
  if (!value.contains(RegExp('[a-z]'))) {
    return 'Password must contain at least one lowercase letter';
  }
  if (!value.contains(RegExp('[0-9]'))) {
    return 'Password must contain at least one number';
  }
  return null;
}

String? _confirmPassword(String value, String password) {
  if (value.isEmpty) return 'Please confirm your password';
  if (value != password) return 'Passwords do not match';
  return null;
}
