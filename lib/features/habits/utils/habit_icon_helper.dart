import 'package:font_awesome_flutter/font_awesome_flutter.dart';

FaIconData habitIconFor(String name, [String category = '']) {
  final text = '$name $category'.toLowerCase();

  if (_hasAny(text, ['water', 'hydration', 'drink'])) {
    return FontAwesomeIcons.droplet;
  }
  if (_hasAny(text, ['gym', 'workout', 'fitness', 'exercise', 'run'])) {
    return FontAwesomeIcons.dumbbell;
  }
  if (_hasAny(text, ['meditation', 'focus', 'mind', 'zen'])) {
    return FontAwesomeIcons.brain;
  }
  if (_hasAny(text, ['code', 'coding', 'architecture', 'tech', 'deep work'])) {
    return FontAwesomeIcons.laptopCode;
  }
  if (_hasAny(text, ['book', 'read', 'study', 'learn', 'growth'])) {
    return FontAwesomeIcons.bookOpen;
  }
  if (_hasAny(text, ['reflection', 'evening', 'win', 'night', 'journal'])) {
    return FontAwesomeIcons.moon;
  }
  return FontAwesomeIcons.leaf;
}

bool _hasAny(String text, List<String> needles) {
  return needles.any(text.contains);
}
