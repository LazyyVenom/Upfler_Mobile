import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_sprites.dart';

const _swiftPath = 'ios/UpflerWatchKit/Sources/UpflerWatchKit/PetSprites.swift';

const _toneChars = {
  PetTone.dark: 'o',
  PetTone.primary: 'p',
  PetTone.secondary: 's',
  PetTone.accent: 'a',
  PetTone.light: 'l',
  PetTone.aura: 'u',
};

const _inkChars = 'bcdefghijkmnqrtvwxyzBCDEFGHIJKMNQRTVWXYZ';

String _hex(int argb) =>
    '0x${argb.toRadixString(16).toUpperCase().padLeft(8, '0')}';

String _color(Color c) => _hex(c.toARGB32());

String _sprite(PixelSprite sprite) {
  final rects = sprite.parts.whereType<PixelRect>().toList();
  final eyes = sprite.parts.whereType<PixelEye>().toList();
  var height = 0;
  for (final r in rects) {
    if (r.opacity != 1) {
      throw StateError('Watch sprites only support opaque pixels');
    }
    height = r.y + r.h > height ? r.y + r.h : height;
  }
  final grid = List.generate(height, (_) => List.filled(32, '.'));
  final inks = <int, String>{};
  for (final r in rects) {
    final char = r.tone != null
        ? _toneChars[r.tone]!
        : inks.putIfAbsent(r.argb!, () => _inkChars[inks.length]);
    for (var y = r.y; y < r.y + r.h; y++) {
      for (var x = r.x; x < r.x + r.w; x++) {
        grid[y][x] = char;
      }
    }
  }
  final b = StringBuffer()
    ..writeln('            PetSprite(')
    ..writeln('                rows: [');
  for (final row in grid) {
    b.writeln('                    "${row.join()}",');
  }
  b
    ..writeln('                ],')
    ..write('                inks: [');
  if (inks.isEmpty) {
    b.write(':');
  } else {
    b.write(inks.entries.map((e) => '"${e.value}": ${_hex(e.key)}').join(', '));
  }
  b
    ..writeln('],')
    ..writeln(
      '                eyes: [${eyes.map((e) => 'PetEye(x: ${e.x}, y: ${e.y}, argb: ${_hex(e.argb)})').join(', ')}],',
    )
    ..writeln(
      '                legY: ${sprite.legY}, mouth: PetPoint(x: ${sprite.mouth.x}, y: ${sprite.mouth.y}),',
    )
    ..writeln(
      '                crown: PetPoint(x: ${sprite.crown.x}, y: ${sprite.crown.y}),',
    )
    ..write(
      '                shadow: PetSpan(x: ${sprite.shadow.x}, y: ${sprite.shadow.y}, w: ${sprite.shadow.w}))',
    );
  return b.toString();
}

String generateWatchPetSprites() {
  final b = StringBuffer()
    ..writeln('import Foundation')
    ..writeln()
    ..writeln('extension PetArt {')
    ..writeln('    static let fallbackSpecies = "$petFallbackSpeciesId"')
    ..writeln()
    ..writeln('    static let palettes: [String: PetPalette] = [');
  for (final e in petPalettes.entries) {
    final p = e.value;
    b
      ..writeln('        "${e.key}": PetPalette(')
      ..writeln(
        '            primary: ${_color(p.primary)}, secondary: ${_color(p.secondary)}, accent: ${_color(p.accent)},',
      )
      ..writeln(
        '            dark: ${_color(p.dark)}, light: ${_color(p.light)}, eye: ${_color(p.eye)}, aura: ${_color(p.aura)}),',
      );
  }
  b
    ..writeln('    ]')
    ..writeln()
    ..writeln('    static let sprites: [String: [PetStage: PetSprite]] = [');
  for (final e in petSprites.entries) {
    b.writeln('        "${e.key}": [');
    for (final stage in PetStage.values) {
      b
        ..writeln('            .${stage.name}:')
        ..writeln('${_sprite(e.value[stage]!)},');
    }
    b.writeln('        ],');
  }
  b
    ..writeln('    ]')
    ..writeln('}');
  return b.toString();
}

void main() {
  test('watch pet sprites match the iPhone pixel pets', () {
    final generated = generateWatchPetSprites();
    final file = File(_swiftPath);
    if (Platform.environment['UPDATE_WATCH_PETS'] == '1') {
      file.writeAsStringSync(generated);
    }
    expect(file.readAsStringSync(), generated);
  });

  test('every species ships every stage to the watch', () {
    final generated = generateWatchPetSprites();
    for (final species in petSprites.keys) {
      expect(generated, contains('"$species": ['));
      expect(generated, contains('"$species": PetPalette('));
    }
    expect(
      RegExp(r'\.(baby|companion|awakened):').allMatches(generated).length,
      petSprites.length * PetStage.values.length,
    );
  });
}
