import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';

void installFailureErrorWidget({bool release = kReleaseMode}) {
  if (release) ErrorWidget.builder = buildFailureErrorWidget;
}
