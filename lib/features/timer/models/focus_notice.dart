import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FocusNotice {
  const FocusNotice({required this.id, required this.text, this.icon});

  final int id;
  final String text;
  final FaIconData? icon;
}
