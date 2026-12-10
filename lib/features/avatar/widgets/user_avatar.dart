import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_markup.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_seed.dart';
import 'package:upfler_mobile/features/avatar/widgets/markup_avatar_painter.dart';
import 'package:upfler_mobile/features/avatar/widgets/pixel_avatar.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

abstract final class AvatarSize {
  static const double xs = 24;
  static const double sm = 32;
  static const double md = 40;
  static const double lg = 64;
  static const double xl = 80;
}

final class UserAvatar extends StatelessWidget {
  const UserAvatar({
    this.src,
    this.username,
    this.name,
    this.config,
    this.size = AvatarSize.md,
    this.onTap,
    super.key,
  });

  final String? src;
  final String? username;
  final String? name;
  final PixelAvatarConfig? config;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final radius = size / 2;
    final borderRadius = BorderRadius.circular(radius);

    return GestureDetector(
      onTap: onTap,
      child: Semantics(
        label: _nonEmpty(name) ?? _nonEmpty(username) ?? 'Avatar',
        image: true,
        child: SizedBox.square(
          dimension: size,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: ui.surfaceOverlay,
              borderRadius: borderRadius,
              border: Border.all(color: ui.borderBold.withValues(alpha: 0.4)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(UiBorder.width),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  radius > 1 ? radius - 1 : 0,
                ),
                child: _content(context),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    final source = _nonEmpty(src?.trim());
    if (source != null) {
      return _fromSource(context, source) ?? _initials(context);
    }
    final avatarConfig = config;
    if (avatarConfig != null) {
      return PixelAvatar(config: avatarConfig, size: size);
    }
    final seed = _nonEmpty(username) ?? _nonEmpty(name);
    if (seed != null && seed.trim().isNotEmpty) {
      return PixelAvatar(config: deterministicAvatarConfig(seed), size: size);
    }
    return _initials(context);
  }

  Widget? _fromSource(BuildContext context, String source) {
    if (source.startsWith('http://') || source.startsWith('https://')) {
      final pixels = (size * MediaQuery.devicePixelRatioOf(context)).ceil();
      return Image.network(
        source,
        width: size,
        height: size,
        cacheWidth: pixels,
        cacheHeight: pixels,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (context, error, stackTrace) => _initials(context),
      );
    }
    final parsed = avatarMarkupFromSrc(source);
    if (parsed == null) return null;
    return CustomPaint(
      size: Size.square(size),
      painter: MarkupAvatarPainter(markup: parsed),
    );
  }

  Widget _initials(BuildContext context) {
    final ui = context.ui;
    return ColoredBox(
      color: ui.surfaceOverlay,
      child: Center(
        child: UiText(
          _initialsText(),
          size: UiTextSize.xs,
          weight: UiWeight.semibold,
          leading: UiLeading.none,
          color: ui.textMuted,
        ),
      ),
    );
  }

  String _initialsText() {
    final target = _nonEmpty(name) ?? _nonEmpty(username) ?? 'UP';
    final parts = target.trim().split(' ');
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    final head = target
        .substring(0, target.length < 2 ? target.length : 2)
        .toUpperCase();
    return head.isEmpty ? 'UP' : head;
  }
}

String? _nonEmpty(String? value) =>
    value == null || value.isEmpty ? null : value;
