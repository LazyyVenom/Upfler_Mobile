String profileHabitPath(String templateId, {String? username}) {
  return Uri(
    path: 'habits/$templateId',
    queryParameters: username == null ? null : {'user': username},
  ).toString();
}
