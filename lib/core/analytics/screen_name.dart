final _uuid = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
  caseSensitive: false,
);
final _numeric = RegExp(r'^\d+$');
const _usernameParents = {'users', 'u'};
const _usernameParams = {':username'};

String? screenNameFor(String? raw) {
  if (raw == null) return null;
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return null;
  final path = Uri.tryParse(trimmed)?.path ?? trimmed.split('?').first;
  final segments = path.split('/').where((s) => s.isNotEmpty).toList();
  if (segments.isEmpty) return '/';
  final out = <String>[];
  for (var i = 0; i < segments.length; i++) {
    final segment = segments[i];
    final parent = i > 0 ? segments[i - 1] : null;
    if (_usernameParams.contains(segment) ||
        (parent != null && _usernameParents.contains(parent))) {
      out.add(':username');
    } else if (segment.startsWith(':') ||
        _uuid.hasMatch(segment) ||
        _numeric.hasMatch(segment)) {
      out.add(':id');
    } else {
      out.add(segment);
    }
  }
  final joined = out.join('/');
  return path.startsWith('/') ? '/$joined' : joined;
}
