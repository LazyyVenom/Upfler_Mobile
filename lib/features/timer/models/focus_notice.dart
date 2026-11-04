import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';

class FocusNotice {
  const FocusNotice({
    required this.id,
    this.text = '',
    this.icon,
    this.rewards,
  });

  final int id;
  final String text;
  final FaIconData? icon;
  final RewardSummary? rewards;
}
