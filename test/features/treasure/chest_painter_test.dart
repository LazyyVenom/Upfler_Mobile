import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/widgets/chest_painter.dart';
import 'package:upfler_mobile/features/treasure/widgets/chest_sprites.dart';
import 'package:upfler_mobile/features/treasure/widgets/chest_view.dart';

void main() {
  test('every chest tier has a sprite with body, lid and interior parts', () {
    for (final tier in ChestTier.values) {
      final sprite = chestSprites[tier];
      expect(sprite, isNotNull, reason: tier.name);
      expect(sprite!.body, isNotEmpty, reason: tier.name);
      expect(sprite.lid, isNotEmpty, reason: tier.name);
      expect(sprite.interior, isNotEmpty, reason: tier.name);
    }
  });

  test('chest painter paints every tier at closed, opening and open', () {
    const openness = [0.0, 0.4, 1.0];
    for (final tier in ChestTier.values) {
      for (final value in openness) {
        final recorder = PictureRecorder();
        final canvas = Canvas(recorder);
        final painter = ChestPainter(tier: tier, openness: value);
        expect(
          () => painter.paint(canvas, const Size(120, 120)),
          returnsNormally,
          reason: '${tier.name} $value',
        );
        expect(recorder.endRecording().approximateBytesUsed, greaterThan(0));
      }
    }
  });

  test('chest painter repaints only when tier or openness changes', () {
    const base = ChestPainter(tier: ChestTier.wooden, openness: 0);
    expect(base.shouldRepaint(base), isFalse);
    expect(
      base.shouldRepaint(const ChestPainter(tier: ChestTier.iron, openness: 0)),
      isTrue,
    );
    expect(
      base.shouldRepaint(
        const ChestPainter(tier: ChestTier.wooden, openness: 1),
      ),
      isTrue,
    );
  });

  testWidgets('chest view renders each tier in each lid state', (tester) async {
    for (final tier in ChestTier.values) {
      for (final state in ChestLidState.values) {
        await tester.pumpWidget(
          MaterialApp(
            home: Center(
              child: ChestView(tier: tier, state: state, size: 120),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '${tier.name} $state');
      }
    }
  });
}
