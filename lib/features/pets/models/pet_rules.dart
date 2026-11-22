import 'package:upfler_mobile/features/pets/models/pet.dart';

const petStage1MaxLevel = 9;
const petStage2MaxLevel = 24;

const _bondCooldown = Duration(hours: 1);
const _sleepyAfter = Duration(hours: 18);

enum PetStage { baby, companion, awakened }

enum PetMood { sleepy, hungry, content, ecstatic }

enum PetAnim { idle, happy, eating, sleeping }

extension PetStageLabel on PetStage {
  String get label => switch (this) {
    PetStage.baby => 'Baby',
    PetStage.companion => 'Companion',
    PetStage.awakened => 'Awakened',
  };
}

extension PetMoodLabel on PetMood {
  String get label => switch (this) {
    PetMood.sleepy => 'Resting',
    PetMood.hungry => 'Hungry',
    PetMood.content => 'Content',
    PetMood.ecstatic => 'In The Zone',
  };
}

PetStage petStageForLevel(int level) {
  if (level < 10) {
    return PetStage.baby;
  }
  if (level < 25) {
    return PetStage.companion;
  }
  return PetStage.awakened;
}

int requiredXpForLevel(int level) => 100 + (level - 1) * 60;

int bondCooldownMinutes(Pet pet, DateTime now) {
  final last = pet.lastInteractedAt;
  if (last == null) {
    return 0;
  }
  final remaining = last.add(_bondCooldown).difference(now);
  if (remaining <= Duration.zero) {
    return 0;
  }
  return (remaining.inMilliseconds / Duration.millisecondsPerMinute).ceil();
}

PetMood calculatePetMood(Pet pet, DateTime now) {
  final lastActive = pet.lastInteractedAt ?? pet.unlockedAt;
  if (now.difference(lastActive) > _sleepyAfter) {
    return PetMood.sleepy;
  }
  if (pet.vitality < 30) {
    return PetMood.hungry;
  }
  if (pet.vitality >= 80 && pet.wisdomPoints > 0) {
    return PetMood.ecstatic;
  }
  return PetMood.content;
}
