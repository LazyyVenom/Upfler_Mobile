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
