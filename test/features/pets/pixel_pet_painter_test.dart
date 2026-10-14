import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_painter.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_sprites.dart';

const _species = ['fox', 'kitty', 'shiba', 'owl', 'dragon'];

void main() {
  test('every species has a palette and a sprite for every stage', () {
    for (final species in _species) {
      expect(petPalettes.containsKey(species), isTrue, reason: species);
      for (final stage in PetStage.values) {
        final sprite = petSprites[species]?[stage];
        expect(sprite, isNotNull, reason: '$species $stage');
        expect(sprite!.parts, isNotEmpty, reason: '$species $stage');
      }
    }
  });

  test('sprite geometry stays inside the 32 by 32 grid', () {
    for (final species in petSprites.values) {
      for (final sprite in species.values) {
        for (final part in sprite.parts) {
          if (part is PixelRect) {
            expect(part.x, inInclusiveRange(-1, 32));
            expect(part.y, inInclusiveRange(-1, 32));
            expect(part.x + part.w, inInclusiveRange(0, 33));
            expect(part.y + part.h, inInclusiveRange(0, 33));
          }
        }
      }
    }
  });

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
  });
}
