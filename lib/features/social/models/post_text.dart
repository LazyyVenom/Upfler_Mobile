bool hasPostText(String? value) => value != null && value.trim().isNotEmpty;

bool canPublishPost({
  required String title,
  required String content,
  required int attachmentCount,
}) => hasPostText(title) || hasPostText(content) || attachmentCount > 0;

String postPreviewText({String? title, String? content}) {
  if (hasPostText(title)) return title!.trim();
  final plain = content == null ? '' : _plainText(content);
  return plain.isEmpty ? 'Untitled' : plain;
}

String _plainText(String value) {
  return value
      .replaceAll(RegExp(r'```[\s\S]*?```'), ' ')
      .replaceAll(RegExp(r'[`*_>#~\[\]()!-]'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
