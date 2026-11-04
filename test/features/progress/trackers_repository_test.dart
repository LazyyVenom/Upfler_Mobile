import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/progress/data/trackers_repository.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';
import 'package:upfler_mobile/features/progress/models/tracker_unit.dart';
import 'package:upfler_mobile/features/progress/models/unit_position.dart';

import '../../support/fake_responder_adapter.dart';

const _trackerId = '5d6e7f80-9a1b-4c2d-8e3f-4a5b6c7d8e9f';
const _entryId = '6e7f8091-a2b3-4d4e-9f50-6b7c8d9e0f1a';
const _unitId = '7f8091a2-b3c4-4e5f-8061-7c8d9e0f1a2b';

Map<String, dynamic> _trackerJson({double current = 12}) => {
  'id': _trackerId,
  'title': 'Books read',
  'current_value': current,
  'target_value': 24,
  'unit_label': 'books',
  'unit_position': 'suffix',
  'step': 1,
  'color_theme': 'emerald',
  'created_at': '2026-01-01T00:00:00Z',
};

Map<String, dynamic> _entryJson() => {
  'id': _entryId,
  'amount': 2.5,
  'note': 'Chapter 4',
  'created_at': '2026-10-14T08:00:00Z',
};

Map<String, dynamic> _unitJson() => {
  'id': _unitId,
  'label': 'Kilometres',
  'value': 'km',
  'position': 'suffix',
  'category': 'distance',
  'is_system': false,
};

void main() {
  test('fetchAll reads the tracker list', () async {
    final adapter = FakeResponderAdapter.json([
      _trackerJson(),
      _trackerJson(current: 3),
    ]);
    final repo = TrackersRepository(buildFakeDio(adapter));

    final trackers = await repo.fetchAll();

    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.path, '/progress-trackers');
    expect(trackers, hasLength(2));
    expect(trackers.first.id, _trackerId);
    expect(trackers.first.currentValue, 12.0);
    expect(trackers.first.unitPosition, UnitPosition.suffix);
    expect(trackers.first.colorTheme, 'emerald');
    expect(trackers.last.currentValue, 3.0);
  });

  test('create posts the tracker body and parses the response', () async {
    final adapter = FakeResponderAdapter.json(_trackerJson());
    final repo = TrackersRepository(buildFakeDio(adapter));

    final tracker = await repo.create(
      const TrackerCreate(
        title: 'Books read',
        targetValue: 24,
        unitLabel: 'books',
        colorTheme: 'emerald',
        publishingType: PublishingType.private,
      ),
    );

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/progress-trackers');
    expect(request.data, {
      'title': 'Books read',
      'target_value': 24.0,
      'unit_label': 'books',
      'unit_position': 'suffix',
      'step': 1.0,
      'color_theme': 'emerald',
      'publishing_type': 'PRIVATE',
    });
    expect(tracker.targetValue, 24.0);
  });

  test('update sends only the fields that were set', () async {
    final adapter = FakeResponderAdapter.json(_trackerJson());
    final repo = TrackersRepository(buildFakeDio(adapter));

    await repo.update(
      _trackerId,
      const TrackerUpdate(title: 'Novels read', step: 2),
    );

    final request = adapter.requests.single;
    expect(request.method, 'PATCH');
    expect(request.path, '/progress-trackers/$_trackerId');
    expect(request.data, {'title': 'Novels read', 'step': 2.0});
  });

  test(
    'update clears unit_label and color_theme only when requested',
    () async {
      final adapter = FakeResponderAdapter.json(_trackerJson());
      final repo = TrackersRepository(buildFakeDio(adapter));

      await repo.update(
        _trackerId,
        const TrackerUpdate(clearUnitLabel: true, clearColorTheme: true),
      );

      expect(adapter.requests.single.data, {
        'unit_label': null,
        'color_theme': null,
      });
    },
  );

  test('delete calls the tracker endpoint', () async {
    final adapter = FakeResponderAdapter.json(null, status: 204);
    final repo = TrackersRepository(buildFakeDio(adapter));

    await repo.delete(_trackerId);

    expect(adapter.requests.single.method, 'DELETE');
    expect(adapter.requests.single.path, '/progress-trackers/$_trackerId');
  });

  test('addEntry posts the entry and returns the updated tracker', () async {
    final adapter = FakeResponderAdapter.json(_trackerJson(current: 14.5));
    final repo = TrackersRepository(buildFakeDio(adapter));

    final tracker = await repo.addEntry(
      _trackerId,
      const TrackerEntryCreate(amount: 2.5, note: 'Chapter 4'),
    );

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/progress-trackers/$_trackerId/entries');
    expect(request.data, {'amount': 2.5, 'note': 'Chapter 4'});
    expect(tracker.currentValue, 14.5);
  });

  test('fetchEntries sends the limit and parses entries', () async {
    final adapter = FakeResponderAdapter.json([_entryJson()]);
    final repo = TrackersRepository(buildFakeDio(adapter));

    final entries = await repo.fetchEntries(_trackerId, limit: 10);

    final request = adapter.requests.single;
    expect(request.method, 'GET');
    expect(request.path, '/progress-trackers/$_trackerId/entries');
    expect(request.queryParameters, {'limit': 10});
    expect(entries.single.id, _entryId);
    expect(entries.single.amount, 2.5);
    expect(entries.single.note, 'Chapter 4');
  });

  test('fetchEntries defaults to limit 50', () async {
    final adapter = FakeResponderAdapter.json(<Map<String, dynamic>>[]);
    final repo = TrackersRepository(buildFakeDio(adapter));

    await repo.fetchEntries(_trackerId);

    expect(adapter.requests.single.queryParameters, {'limit': 50});
  });

  test('deleteEntry calls the entry endpoint', () async {
    final adapter = FakeResponderAdapter.json(null, status: 204);
    final repo = TrackersRepository(buildFakeDio(adapter));

    await repo.deleteEntry(_trackerId, _entryId);

    expect(adapter.requests.single.method, 'DELETE');
    expect(
      adapter.requests.single.path,
      '/progress-trackers/$_trackerId/entries/$_entryId',
    );
  });

  test('setValue puts the value and returns the updated tracker', () async {
    final adapter = FakeResponderAdapter.json(_trackerJson(current: 20));
    final repo = TrackersRepository(buildFakeDio(adapter));

    final tracker = await repo.setValue(
      _trackerId,
      const TrackerValueSet(value: 20, note: 'Recount'),
    );

    final request = adapter.requests.single;
    expect(request.method, 'PUT');
    expect(request.path, '/progress-trackers/$_trackerId/value');
    expect(request.data, {'value': 20.0, 'note': 'Recount'});
    expect(tracker.currentValue, 20.0);
  });

  test('fetchUnits reads the unit list', () async {
    final adapter = FakeResponderAdapter.json([_unitJson()]);
    final repo = TrackersRepository(buildFakeDio(adapter));

    final units = await repo.fetchUnits();

    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.path, '/tracker-units');
    expect(units.single, isA<TrackerUnit>());
    expect(units.single.label, 'Kilometres');
    expect(units.single.isSystem, isFalse);
  });

  test('createUnit posts the unit body and parses the response', () async {
    final adapter = FakeResponderAdapter.json(_unitJson());
    final repo = TrackersRepository(buildFakeDio(adapter));

    final unit = await repo.createUnit(
      const TrackerUnitCreate(
        label: 'Kilometres',
        value: 'km',
        category: 'distance',
      ),
    );

    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/tracker-units');
    expect(request.data, {
      'label': 'Kilometres',
      'value': 'km',
      'position': 'suffix',
      'category': 'distance',
    });
    expect(unit.id, _unitId);
  });

  test('deleteUnit calls the unit endpoint', () async {
    final adapter = FakeResponderAdapter.json(null, status: 204);
    final repo = TrackersRepository(buildFakeDio(adapter));

    await repo.deleteUnit(_unitId);

    expect(adapter.requests.single.method, 'DELETE');
    expect(adapter.requests.single.path, '/tracker-units/$_unitId');
  });
}
