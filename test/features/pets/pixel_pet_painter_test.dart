import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_painter.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_sprites.dart';

const _species = ['fox', 'kitty', 'shiba', 'owl', 'dragon', 'tabby'];

Future<Uint8List> _render(PixelPetPainter painter) async {
  final recorder = ui.PictureRecorder();
  painter.paint(Canvas(recorder), const Size(64, 64));
  final image = await recorder.endRecording().toImage(64, 64);
  final bytes = await image.toByteData();
  image.dispose();
  return bytes!.buffer.asUint8List();
}

void main() {
  test('every species has a palette and a sprite for every stage', () {
    for (final species in _species) {
      expect(petPalettes.containsKey(species), isTrue, reason: species);
      for (final stage in PetStage.values) {
        final sprite = petSprites[species]?[stage];
        expect(sprite, isNotNull, reason: '$species $stage');
        expect(sprite!.parts, isNotEmpty, reason: '$species $stage');
        expect(
          sprite.parts.whereType<PixelEye>(),
          isNotEmpty,
          reason: '$species $stage',
        );
      }
    }
  });

  test('sprite geometry and anchors stay inside the 32 by 32 grid', () {
    for (final species in petSprites.values) {
      for (final sprite in species.values) {
        for (final part in sprite.parts) {
          if (part is PixelRect) {
            expect(part.x, inInclusiveRange(0, 31));
            expect(part.y, inInclusiveRange(0, 31));
            expect(part.x + part.w, inInclusiveRange(1, 32));
            expect(part.y + part.h, inInclusiveRange(1, 32));
          }
        }
        expect(sprite.legY, inInclusiveRange(1, 31));
        expect(sprite.mouth.x, inInclusiveRange(5, 31));
        expect(sprite.crown.y, inInclusiveRange(0, 31));
        expect(sprite.shadow.y, lessThan(32));
      }
    }
  });

  test('stages are distinct drawings for every species', () async {
    for (final species in _species) {
      final drawings = <Uint8List>[
        for (final stage in PetStage.values)
          await _render(
            PixelPetPainter(
              speciesId: species,
              stage: stage,
              mood: PetMood.content,
            ),
          ),
      ];
      for (var i = 0; i < drawings.length; i++) {
        for (var j = i + 1; j < drawings.length; j++) {
          expect(
            drawings[i],
            isNot(equals(drawings[j])),
            reason: '$species ${PetStage.values[i]} ${PetStage.values[j]}',
          );
        }
      }
    }
  });

  test(
    'every species, stage and animation paints and its frames differ',
    () async {
      for (final species in _species) {
        for (final stage in PetStage.values) {
          for (final anim in PetAnim.values) {
            final frames = <Uint8List>[];
            for (var frame = 0; frame < anim.frameCount; frame++) {
              frames.add(
                await _render(
                  PixelPetPainter(
                    speciesId: species,
                    stage: stage,
                    mood: PetMood.content,
                    anim: anim,
                    frame: frame,
                  ),
                ),
              );
            }
            final reason = '$species $stage $anim';
            expect(frames.length, greaterThanOrEqualTo(2), reason: reason);
            expect(frames.first.any((b) => b != 0), isTrue, reason: reason);
            for (var i = 1; i < frames.length; i++) {
              expect(
                frames[i],
                isNot(equals(frames[i - 1])),
                reason: '$reason frame $i',
              );
            }
            expect(
              frames.last,
              isNot(equals(frames.first)),
              reason: '$reason loop seam',
            );
          }
        }
      }
    },
  );

  testWidgets('paints every species, stage and mood without error', (
    tester,
  ) async {
    for (final species in _species) {
      for (final stage in PetStage.values) {
        for (final mood in PetMood.values) {
          await tester.pumpWidget(
            MaterialApp(
              home: Center(
                child: PixelPet(
                  speciesId: species,
                  stage: stage,
                  mood: mood,
                  size: 64,
                ),
              ),
            ),
          );
          expect(
            tester.takeException(),
            isNull,
            reason: '$species $stage $mood',
          );
          expect(find.byType(CustomPaint), findsWidgets);
        }
      }
    }
  });

  testWidgets('pixel pet defaults to idle and advances animation frames', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PixelPet(speciesId: 'fox', stage: PetStage.baby),
      ),
    );
    final pet = tester.widget<PixelPet>(find.byType(PixelPet));
    expect(pet.anim, PetAnim.idle);
    PixelPetPainter painter() => tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((paint) => paint.painter)
        .whereType<PixelPetPainter>()
        .single;
    expect(painter().frame, 0);
    await tester.pump(PetAnim.idle.frameDuration);
    expect(painter().frame, 1);

    await tester.pumpWidget(
      const MaterialApp(
        home: PixelPet(
          speciesId: 'fox',
          stage: PetStage.baby,
          anim: PetAnim.happy,
        ),
      ),
    );
    expect(painter().anim, PetAnim.happy);
    expect(painter().frame, 0);
    await tester.pump(PetAnim.happy.frameDuration);
    expect(painter().frame, 1);
  });

  testWidgets('pixel pet holds still when animations are disabled', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: PixelPet(speciesId: 'owl', stage: PetStage.companion),
        ),
      ),
    );
    await tester.pump(PetAnim.idle.frameDuration * 3);
    final painter = tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((paint) => paint.painter)
        .whereType<PixelPetPainter>()
        .single;
    expect(painter.frame, 0);
  });

  testWidgets('unknown species falls back to the fox sprite', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PixelPet(speciesId: 'unknown', stage: PetStage.baby),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  test('painter repaints only when its inputs change', () {
    const base = PixelPetPainter(
      speciesId: 'fox',
      stage: PetStage.baby,
      mood: PetMood.content,
    );
    expect(base.shouldRepaint(base), isFalse);
    expect(
      base.shouldRepaint(
        const PixelPetPainter(
          speciesId: 'fox',
          stage: PetStage.baby,
          mood: PetMood.sleepy,
        ),
      ),
      isTrue,
    );
    expect(
      base.shouldRepaint(
        const PixelPetPainter(
          speciesId: 'fox',
          stage: PetStage.baby,
          mood: PetMood.content,
          frame: 1,
        ),
      ),
      isTrue,
    );
    expect(
      base.shouldRepaint(
        const PixelPetPainter(
          speciesId: 'fox',
          stage: PetStage.baby,
          mood: PetMood.content,
          anim: PetAnim.eating,
        ),
      ),
      isTrue,
    );
  });
}
