import 'dart:convert';

String? userIdFromAccessToken(String? token) {
  if (token == null) return null;
  final parts = token.split('.');
  if (parts.length != 3) return null;
  try {
    final payload = utf8.decode(
      base64Url.decode(base64Url.normalize(parts[1])),
    );
    final claims = jsonDecode(payload);
    if (claims is! Map) return null;
    final id = claims['id'] ?? claims['sub'];
    return id is String && id.isNotEmpty ? id : null;
  } on Object {
    return null;
  }
}
