import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/utils/habit_icon_helper.dart';

class HabitIcon extends StatelessWidget {
  const HabitIcon({
    super.key,
    required this.name,
    this.category = '',
    this.size,
    this.color,
  });

  final String name;
  final String category;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return FaIcon(habitIconFor(name, category), size: size, color: color);
  }
}
