import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_color.dart';
import 'package:upfler_mobile/shared/utils/lru_cache.dart';

final class AvatarMarkupFill {
  const AvatarMarkupFill({required this.path, required this.color});

  final Path path;
  final Color color;
}

final class AvatarMarkup {
  const AvatarMarkup({required this.viewBoxSize, required this.fills});

  final double viewBoxSize;
  final List<AvatarMarkupFill> fills;
}

const _svgDataPrefix = 'data:image/svg+xml';
const _defaultViewBoxSize = 32.0;

String? svgMarkupFromSrc(String src) {
  final trimmed = src.trim();
  if (trimmed.startsWith('<svg') || trimmed.startsWith('<?xml')) return trimmed;
  if (!trimmed.startsWith(_svgDataPrefix)) return null;
  final comma = trimmed.indexOf(',');
  if (comma < 0) return null;
  try {
    return Uri.decodeComponent(trimmed.substring(comma + 1));
  } on ArgumentError {
    return null;
  }
}

final _parsedSources = LruCache<String, AvatarMarkup?>(128);

AvatarMarkup? avatarMarkupFromSrc(String src) =>
    _parsedSources.putIfAbsent(src, () {
      final markup = svgMarkupFromSrc(src);
      return markup == null ? null : parseAvatarMarkup(markup);
    });

AvatarMarkup? parseAvatarMarkup(String markup) {
  final root = RegExp(r'<svg\b([^>]*)>').firstMatch(markup);
  if (root == null) return null;
  final viewBoxSize = _viewBoxSize(_attributes(root.group(1)!)['viewBox']);

  final frames = <_Frame>[const _Frame(fill: null, opacity: 1)];
  final fills = <AvatarMarkupFill>[];
  final tags = RegExp(r'<(/?)([A-Za-z]+)([^>]*?)(/?)>');

  for (final match in tags.allMatches(markup)) {
    final name = match.group(2)!;
    if (match.group(1) == '/') {
      if (name == 'g' && frames.length > 1) frames.removeLast();
      continue;
    }
    final attributes = _attributes(match.group(3)!);
    final selfClosing = match.group(4) == '/';
    if (name == 'g') {
      if (!selfClosing) frames.add(_Frame.inherit(frames.last, attributes));
      continue;
    }
    if (name != 'rect' && name != 'polygon') continue;

    final frame = _Frame.inherit(frames.last, attributes);
    final fillValue = frame.fill ?? '#000000';
    if (fillValue == 'none') continue;
    final baseColor = parseAvatarHex(fillValue);
    if (baseColor == null) continue;

    final path = name == 'rect'
        ? _rectPath(attributes)
        : _polygonPath(attributes);
    if (path == null) continue;
    fills.add(
      AvatarMarkupFill(
        path: path,
        color: baseColor.withValues(alpha: frame.opacity),
      ),
    );
  }

  return AvatarMarkup(viewBoxSize: viewBoxSize, fills: fills);
}

final class _Frame {
  const _Frame({required this.fill, required this.opacity});

  factory _Frame.inherit(_Frame parent, Map<String, String> attributes) {
    final own = double.tryParse(attributes['opacity'] ?? '') ?? 1;
    return _Frame(
      fill: attributes['fill'] ?? parent.fill,
      opacity: parent.opacity * own,
    );
  }

  final String? fill;
  final double opacity;
}

final _attributePattern = RegExp(
  r'([A-Za-z_:][-A-Za-z0-9_:.]*)\s*=\s*"([^"]*)"',
);
final _numberPattern = RegExp(r'-?\d*\.?\d+(?:[eE][-+]?\d+)?');

Map<String, String> _attributes(String source) {
  return {
    for (final match in _attributePattern.allMatches(source))
      match.group(1)!: match.group(2)!,
  };
}

double _viewBoxSize(String? viewBox) {
  if (viewBox == null) return _defaultViewBoxSize;
  final numbers = _numbers(viewBox);
  if (numbers.length != 4 || numbers[2] <= 0) return _defaultViewBoxSize;
  return numbers[2];
}

Path? _rectPath(Map<String, String> attributes) {
  final x = _double(attributes['x']);
  final y = _double(attributes['y']);
  final width = _double(attributes['width']);
  final height = _double(attributes['height']);
  if (width <= 0 || height <= 0) return null;
  return Path()..addRect(Rect.fromLTWH(x, y, width, height));
}

Path? _polygonPath(Map<String, String> attributes) {
  final numbers = _numbers(attributes['points'] ?? '');
  if (numbers.length < 6 || numbers.length.isOdd) return null;
  final path = Path()..moveTo(numbers[0], numbers[1]);
  for (var i = 2; i < numbers.length; i += 2) {
    path.lineTo(numbers[i], numbers[i + 1]);
  }
  return path..close();
}

List<double> _numbers(String source) {
  return [
    for (final match in _numberPattern.allMatches(source))
      ?double.tryParse(match.group(0)!),
  ];
}

double _double(String? value) => double.tryParse(value ?? '') ?? 0;
