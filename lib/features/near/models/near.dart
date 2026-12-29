import 'package:flutter/foundation.dart';
import 'package:upfler_mobile/features/you/data/country_names.dart';

@immutable
class City {
  const City({
    required this.id,
    required this.name,
    required this.countryCode,
    this.region,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
    id: json['id'] as int,
    name: json['name'] as String,
    region: json['region'] as String?,
    countryCode: json['country_code'] as String,
  );

  final int id;
  final String name;
  final String? region;
  final String countryCode;

  String get country => countryNames[countryCode] ?? countryCode;

  String get label =>
      [name, if (region != null && region != name) region!, country].join(', ');
}

@immutable
class NearSettings {
  const NearSettings({
    this.enabled = false,
    this.adultConfirmed = false,
    this.eligibleOn,
    this.city,
  });

  factory NearSettings.fromJson(Map<String, dynamic> json) => NearSettings(
    enabled: json['enabled'] as bool,
    adultConfirmed: json['adult_confirmed'] as bool,
    eligibleOn: json['eligible_on'] as String?,
    city: json['city'] == null
        ? null
        : City.fromJson(json['city'] as Map<String, dynamic>),
  );

  final bool enabled;
  final bool adultConfirmed;
  final String? eligibleOn;
  final City? city;

  bool get isOn => enabled && city != null;

  bool tooYoungOn(String today) =>
      eligibleOn != null && eligibleOn!.compareTo(today) > 0;

  NearSettings turnedOff() => NearSettings(
    adultConfirmed: adultConfirmed,
    eligibleOn: eligibleOn,
    city: city,
  );
}

typedef NearHabit = ({String id, String name});

NearHabit _habitFrom(Object? json) {
  final map = json! as Map<String, dynamic>;
  return (id: map['id'] as String, name: map['name'] as String);
}

@immutable
class NearPerson {
  const NearPerson({
    required this.username,
    required this.name,
    required this.habits,
    this.avatarUrl,
    this.streak = 0,
    this.loggedToday = false,
    this.youFollow = false,
    this.followsYou = false,
  });

  factory NearPerson.fromJson(Map<String, dynamic> json) => NearPerson(
    username: json['username'] as String,
    name: json['name'] as String,
    avatarUrl: json['avatar_url'] as String?,
    streak: json['streak'] as int,
    loggedToday: json['logged_today'] as bool,
    habits: [
      for (final habit in json['habits'] as List<dynamic>) _habitFrom(habit),
    ],
    youFollow: json['you_follow'] as bool,
    followsYou: json['follows_you'] as bool,
  );

  final String username;
  final String name;
  final String? avatarUrl;
  final int streak;
  final bool loggedToday;
  final List<NearHabit> habits;
  final bool youFollow;
  final bool followsYou;

  NearPerson withFollowing(bool value) => NearPerson(
    username: username,
    name: name,
    avatarUrl: avatarUrl,
    streak: streak,
    loggedToday: loggedToday,
    habits: habits,
    youFollow: value,
    followsYou: followsYou,
  );
}

enum NearSectionKind {
  sameCity('same_city'),
  similarCity('similar_city'),
  sameCountry('same_country');

  const NearSectionKind(this.value);

  final String value;

  String title(City city) => switch (this) {
    sameCity => 'Same habits in ${city.name}',
    similarCity => 'Similar habits in ${city.name}',
    sameCountry => 'Same habits in ${city.country}',
  };
}

typedef NearSection = ({NearSectionKind kind, List<NearPerson> people});

@immutable
class NearPeople {
  const NearPeople({
    required this.city,
    required this.habits,
    required this.sections,
  });

  factory NearPeople.fromJson(Map<String, dynamic> json) => NearPeople(
    city: City.fromJson(json['city'] as Map<String, dynamic>),
    habits: [
      for (final habit in json['habits'] as List<dynamic>) _habitFrom(habit),
    ],
    sections: [
      for (final section
          in (json['sections'] as List<dynamic>).cast<Map<String, dynamic>>())
        (
          kind: NearSectionKind.values.firstWhere(
            (kind) => kind.value == section['kind'],
          ),
          people: [
            for (final person in section['people'] as List<dynamic>)
              NearPerson.fromJson(person as Map<String, dynamic>),
          ],
        ),
    ],
  );

  final City city;
  final List<NearHabit> habits;
  final List<NearSection> sections;

  NearPerson? find(String username) => sections
      .expand((section) => section.people)
      .where((person) => person.username == username)
      .firstOrNull;

  NearPeople withFollowing(String username, bool value) => NearPeople(
    city: city,
    habits: habits,
    sections: [
      for (final section in sections)
        (
          kind: section.kind,
          people: [
            for (final person in section.people)
              person.username == username
                  ? person.withFollowing(value)
                  : person,
          ],
        ),
    ],
  );
}

typedef NearHabitCount = ({bool enabled, int count});
