import 'package:flutter/widgets.dart';
import 'package:upfler_mobile/shared/theme/ui_typography.dart';

class UiText extends StatelessWidget {
  const UiText(
    this.data, {
    super.key,
    this.size = UiTextSize.sm,
    this.weight = UiWeight.normal,
    this.color,
    this.leading,
    this.tracking = UiTracking.normal,
    this.italic = false,
    this.tabular = false,
    this.decoration,
    this.align,
    this.maxLines,
    this.overflow,
    this.softWrap,
  });

  final String data;
  final UiTextSize size;
  final UiWeight weight;
  final Color? color;
  final UiLeading? leading;
  final UiTracking tracking;
  final bool italic;
  final bool tabular;
  final TextDecoration? decoration;
  final TextAlign? align;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      style: context.text(
        size,
        weight: weight,
        color: color,
        leading: leading,
        tracking: tracking,
        italic: italic,
        tabular: tabular,
        decoration: decoration,
      ),
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null),
      softWrap: softWrap,
    );
  }
}
