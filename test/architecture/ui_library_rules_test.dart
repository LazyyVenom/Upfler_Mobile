import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _roots = ['lib/features', 'lib/app', 'lib/shared/layout'];

const _exempt = {
  'lib/features/pets/widgets/pixel_pet_painter.dart',
  'lib/features/pets/widgets/pixel_pet_sprites.dart',
  'lib/features/treasure/widgets/chest_painter.dart',
  'lib/features/treasure/widgets/chest_sprites.dart',
  'lib/features/avatar/data/avatar_presets.dart',
  'lib/features/avatar/widgets/pixel_avatar_painter.dart',
  'lib/features/avatar/widgets/markup_avatar_painter.dart',
};

final _rawWidgets = RegExp(
  r'\b(ElevatedButton|TextButton|OutlinedButton|FilledButton|IconButton|'
  r'TextField|TextFormField|Checkbox|Switch|AlertDialog|SnackBar|Card|Chip|'
  r'LinearProgressIndicator|CircularProgressIndicator|InkWell|Divider|'
  r'ListTile|PopupMenuButton)\(',
);

final _rawSheets = RegExp(r'\b(showDialog|showModalBottomSheet)\b');

final _literalRadius = RegExp(
  r'\b(BorderRadius|Radius)\.circular\(\s*\d+(\.\d+)?\s*[,)]',
);

final _edgeInsets = RegExp(r'\bEdgeInsets\.\w+\(');

final _sizedBox = RegExp(r'\bSizedBox\(');

final _sizedBoxDimension = RegExp(r'(height|width)\s*:\s*(\d+(\.\d+)?)\b');

final _numberLiteral = RegExp(r'(?<![\w.])(\d+(\.\d+)?)');

final _colorTokens = RegExp(r'\bColors\.|Color\(0x|TextStyle\(');

void main() {
  test('feature, app and layout code uses only the UI library', () {
    final violations = <String>[];
    for (final root in _roots) {
      for (final entity in Directory(root).listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        final path = entity.path.replaceAll(r'\', '/');
        if (_exempt.contains(path)) continue;
        violations.addAll(_scan(path, entity.readAsStringSync()));
      }
    }
    expect(
      violations,
      isEmpty,
      reason: 'UI library violations:\n${violations.join('\n')}',
    );
  });
}

List<String> _scan(String path, String source) {
  final found = <String>[];

  void report(int offset, String what) {
    final line = '\n'.allMatches(source.substring(0, offset)).length + 1;
    found.add('$path:$line: $what');
  }

  for (final match in _colorTokens.allMatches(source)) {
    report(match.start, match.group(0)!);
  }
  for (final match in _rawWidgets.allMatches(source)) {
    report(match.start, '${match.group(1)} (use the UI library widget)');
  }
  for (final match in _rawSheets.allMatches(source)) {
    report(match.start, '${match.group(1)} (use showUiSheet/showUiConfirm)');
  }
  for (final match in _literalRadius.allMatches(source)) {
    report(match.start, '${match.group(1)}.circular with a numeric literal');
  }
  for (final match in _edgeInsets.allMatches(source)) {
    final args = _argumentsAt(source, match.end - 1);
    if (_hasNonZeroLiteral(args)) {
      report(match.start, 'EdgeInsets with a numeric literal');
    }
  }
  for (final match in _sizedBox.allMatches(source)) {
    final args = _topLevelArguments(source, match.end - 1);
    for (final arg in args) {
      final dimension = _sizedBoxDimension.matchAsPrefix(arg.trimLeft());
      if (dimension != null && _isNonZero(dimension.group(2)!)) {
        report(
          match.start,
          'SizedBox ${dimension.group(1)} with a numeric literal',
        );
      }
    }
  }
  return found;
}

List<String> _topLevelArguments(String source, int openParen) {
  final args = <String>[];
  var depth = 0;
  var start = openParen + 1;
  for (var i = openParen; i < source.length; i++) {
    final char = source[i];
    if (char == '(' || char == '[' || char == '{') depth++;
    if (char == ')' || char == ']' || char == '}') {
      depth--;
      if (depth == 0) {
        args.add(source.substring(start, i));
        return args;
      }
    }
    if (char == ',' && depth == 1) {
      args.add(source.substring(start, i));
      start = i + 1;
    }
  }
  return args;
}

String _argumentsAt(String source, int openParen) {
  var depth = 0;
  for (var i = openParen; i < source.length; i++) {
    final char = source[i];
    if (char == '(') depth++;
    if (char == ')') {
      depth--;
      if (depth == 0) return source.substring(openParen + 1, i);
    }
  }
  return source.substring(openParen + 1);
}

bool _hasNonZeroLiteral(String args) {
  for (final match in _numberLiteral.allMatches(args)) {
    if (_isNonZero(match.group(1)!)) return true;
  }
  return false;
}

bool _isNonZero(String literal) => (num.parse(literal)) != 0;
