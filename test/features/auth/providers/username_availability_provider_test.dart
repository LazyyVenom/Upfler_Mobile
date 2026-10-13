import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/features/auth/providers/username_availability_provider.dart';

import '../../../support/fake_responder_adapter.dart';

void main() {
  test('maps async states to availability', () {
    expect(usernameAvailabilityFrom(null), UsernameAvailability.idle);
    expect(
      usernameAvailabilityFrom(const AsyncLoading<bool>()),
      UsernameAvailability.checking,
    );
    expect(
      usernameAvailabilityFrom(const AsyncData(true)),
      UsernameAvailability.available,
    );
    expect(
      usernameAvailabilityFrom(const AsyncData(false)),
      UsernameAvailability.taken,
    );
    expect(
      usernameAvailabilityFrom(
        const AsyncError<bool>('boom', StackTrace.empty),
      ),
      UsernameAvailability.error,
    );
  });

  test('waits for the debounce then queries the username endpoint', () async {
    final adapter = FakeResponderAdapter(
      (_) => (200, <String, dynamic>{'available': true}),
    );
    final container = ProviderContainer(
      overrides: [dioProvider.overrideWithValue(buildFakeDio(adapter))],
    );
    addTearDown(container.dispose);

    final subscription = container.listen(
      usernameAvailabilityProvider('alice'),
      (_, _) {},
    );
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(adapter.requests, isEmpty);
    expect(subscription.read().isLoading, isTrue);

    await Future<void>.delayed(usernameAvailabilityDebounce);
    final result = await container.read(
      usernameAvailabilityProvider('alice').future,
    );
    expect(result, isTrue);
    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.path, '/users/username-available');
    expect(adapter.requests.single.queryParameters, {'username': 'alice'});
  });

  test('skips the request when superseded during the debounce', () async {
    final adapter = FakeResponderAdapter(
      (_) => (200, <String, dynamic>{'available': true}),
    );
    final container = ProviderContainer(
      overrides: [dioProvider.overrideWithValue(buildFakeDio(adapter))],
    );
    addTearDown(container.dispose);

    final first = container.listen(
      usernameAvailabilityProvider('alic'),
      (_, _) {},
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    first.close();
    final second = container.listen(
      usernameAvailabilityProvider('alice'),
      (_, _) {},
    );
    await Future<void>.delayed(usernameAvailabilityDebounce);
    await container.read(usernameAvailabilityProvider('alice').future);
    expect(adapter.requests.map((r) => r.queryParameters['username']), [
      'alice',
    ]);
    second.close();
  });

  test('surfaces failed lookups as an error state', () async {
    final adapter = FakeResponderAdapter(
      (_) => (500, <String, dynamic>{'detail': 'down'}),
    );
    final container = ProviderContainer(
      overrides: [dioProvider.overrideWithValue(buildFakeDio(adapter))],
    );
    addTearDown(container.dispose);

    final subscription = container.listen(
      usernameAvailabilityProvider('alice'),
      (_, _) {},
    );
    await Future<void>.delayed(
      usernameAvailabilityDebounce + const Duration(milliseconds: 50),
    );
    expect(
      usernameAvailabilityFrom(subscription.read()),
      UsernameAvailability.error,
    );
  });
}
