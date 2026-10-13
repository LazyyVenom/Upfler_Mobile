const _placeholderIconHost = 'placehold.co';

String? templateIconSrc(String? url) {
  if (url == null || url.isEmpty || url.contains(_placeholderIconHost)) {
    return null;
  }
  return url;
}
