import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/test_app.dart';

final overviewJson = {
  'start_date': '2026-10-05',
  'end_date': '2026-10-14',
  'habits': [
    {
      'template_id': 'h1',
      'name': 'Read',
      'unit_abbreviation': 'pages',
      'target_value': 10,
      'target_type': 'DAILY',
      'streak': 3,
      'longest_streak': 5,
      'days': [
        for (var i = 5; i <= 14; i++)
          {
            'date': '2026-10-${i.toString().padLeft(2, '0')}',
            'value': i == 14 ? 4 : 10,
            'status': i == 14 ? 'INCOMPLETE' : 'COMPLETE',
          },
      ],
    },
  ],
  'daily_summary': [
    for (var i = 5; i <= 14; i++)
      {
        'date': '2026-10-${i.toString().padLeft(2, '0')}',
        'completed_count': i == 14 ? 0 : 1,
        'total_habits': 1,
        'percentage': i == 14 ? 0 : 100,
      },
  ],
  'today': {'completed': 0, 'total': 1, 'rate': 0.0},
};

final userHabitsJson = [
  {
    'template_id': 'h1',
    'name': 'Read',
    'value': 4,
    'streak': 3,
    'target_value': 10,
    'unit_name': 'pages',
    'unit_abbreviation': 'pages',
    'min_value': 0,
    'target_type': 'DAILY',
    'publishing_type': null,
  },
];

final trackerJson = {
  'id': 't1',
  'title': 'Book Chapters',
  'current_value': 5,
  'target_value': 20,
  'unit_label': 'Chapters',
  'unit_position': 'suffix',
  'step': 1,
  'color_theme': 'emerald',
  'created_at': '2026-10-01T00:00:00Z',
};

final xpJson = {
  'xp': 340,
  'level': 3,
  'required_xp': 200,
  'level_name': 'Sprout',
  'tier': 'Bronze',
  'current_level_xp': 200,
  'next_level_xp': 500,
  'xp_into_level': 140,
  'xp_for_next_level': 300,
  'is_max_level': false,
};

FakeResponderAdapter progressAdapter({
  Object? overview,
  Object? trackers,
  (int, Object?)? trackersResponse,
}) {
  return FakeResponderAdapter((options) {
    final path = options.path;
    final method = options.method;
    if (path == '/habits/me/stats/overview') {
      return (200, overview ?? overviewJson);
    }
    if (path == '/habits/me') return (200, userHabitsJson);
    if (path == '/progress-trackers' && method == 'GET') {
      return trackersResponse ?? (200, trackers ?? [trackerJson]);
    }
    if (path == '/progress-trackers/t1/entries' && method == 'POST') {
      return (200, trackerJson);
    }
    if (path == '/progress-trackers/t1' && method == 'DELETE') {
      return (200, null);
    }
    if (path == '/tracker-units') return (200, <Object?>[]);
    if (path == '/xp/me') return (200, xpJson);
    if (path == '/xp/me/history') return (200, <Object?>[]);
    if (path == '/rewards/me') return (200, <Object?>[]);
    return (404, {'detail': 'not found'});
  });
}

Future<ProviderScope> scopedApp({
  required FakeResponderAdapter adapter,
  required Widget home,
}) async {
  return ProviderScope(
    overrides: [
      ...await testOverrides(adapter: adapter),
      currentUsernameProvider.overrideWith((ref) => 'demo'),
      profileTimeZoneProvider.overrideWith((ref) => 'UTC'),
    ],
    child: MaterialApp(
      theme: themeFor(Brightness.light, AccentId.indigo),
      builder: (context, child) => UiToastHost(child: child!),
      home: home,
    ),
  );
}
