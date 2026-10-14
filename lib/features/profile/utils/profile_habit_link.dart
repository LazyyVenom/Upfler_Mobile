String profileHabitPath(String templateId, {String? username}) {
  return Uri(
    path: '/h/$templateId',
    queryParameters: username == null ? null : {'user': username},
  ).toString();
}
