import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';

Pet _pet({
  int level = 1,
  int vitality = 50,
  int wisdom = 0,
  DateTime? lastInteractedAt,
  DateTime? unlockedAt,
}) {
  return Pet(
    id: 'p',
    speciesId: 'fox',
    nickname: 'Ember',
    isPrimary: true,
    level: level,
    xp: 0,
    vitality: vitality,
    bondPoints: 0,
    wisdomPoints: wisdom,
    spiritPoints: 0,
    unlockedAt: unlockedAt ?? DateTime.utc(2026, 1, 1),
    lastInteractedAt: lastInteractedAt,
  );
}

void main() {
  final now = DateTime.utc(2026, 10, 14, 12);

  test('stage follows level thresholds', () {
    expect(petStageForLevel(1), PetStage.baby);
    expect(petStageForLevel(9), PetStage.baby);
    expect(petStageForLevel(10), PetStage.companion);
    expect(petStageForLevel(24), PetStage.companion);
    expect(petStageForLevel(25), PetStage.awakened);
  });

  test('required xp grows by 60 per level from 100', () {
    expect(requiredXpForLevel(1), 100);
    expect(requiredXpForLevel(2), 160);
    expect(requiredXpForLevel(10), 640);
  });

  test('bond cooldown rounds up remaining minutes', () {
    expect(bondCooldownMinutes(_pet(), now), 0);
    final justNow = _pet(
      lastInteractedAt: now.subtract(const Duration(minutes: 20)),
    );
    expect(bondCooldownMinutes(justNow, now), 40);
    final expired = _pet(
      lastInteractedAt: now.subtract(const Duration(hours: 2)),
    );
    expect(bondCooldownMinutes(expired, now), 0);
  });

  test('mood is sleepy after 18 hours of inactivity', () {
    final idle = _pet(
      lastInteractedAt: now.subtract(const Duration(hours: 19)),
    );
    expect(calculatePetMood(idle, now), PetMood.sleepy);
  });

  test('mood is hungry when vitality is below 30', () {
    final hungry = _pet(vitality: 29, lastInteractedAt: now);
    expect(calculatePetMood(hungry, now), PetMood.hungry);
  });

  test('mood is ecstatic with high vitality and wisdom', () {
    final zone = _pet(vitality: 80, wisdom: 1, lastInteractedAt: now);
    expect(calculatePetMood(zone, now), PetMood.ecstatic);
    final content = _pet(vitality: 80, wisdom: 0, lastInteractedAt: now);
    expect(calculatePetMood(content, now), PetMood.content);
  });

  test('sleepy check falls back to unlock time when never interacted', () {
    final fresh = _pet(unlockedAt: now.subtract(const Duration(hours: 20)));
    expect(calculatePetMood(fresh, now), PetMood.sleepy);
  });
}
