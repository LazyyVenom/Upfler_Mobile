import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

typedef LinkOpener = Future<bool> Function(Uri uri);

final linkOpenerProvider = Provider<LinkOpener>(
  (ref) =>
      (uri) => launchUrl(uri, mode: LaunchMode.externalApplication),
);

final termsUri = Uri.parse('https://upfler.com/terms');
final privacyUri = Uri.parse('https://upfler.com/privacy');
final supportUri = Uri.parse('https://upfler.com/support');
