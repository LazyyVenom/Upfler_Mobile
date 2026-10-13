import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> loadAuthFonts() async {
  final loader = FontLoader('PlusJakartaSans');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$weight.ttf'));
  }
  await loader.load();
}

void useAuthFonts() {
  setUpAll(loadAuthFonts);
}
