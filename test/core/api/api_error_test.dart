import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/api_error.dart';

DioException _err(Object? data, {int? status}) => DioException(
  requestOptions: RequestOptions(path: '/x'),
  type: DioExceptionType.badResponse,
  response: Response(
    requestOptions: RequestOptions(path: '/x'),
    data: data,
    statusCode: status,
  ),
);

void main() {
  test('returns a string detail as is', () {
    expect(
      apiErrorMessage(_err({'detail': 'Wrong password'}), 'fb'),
      'Wrong password',
    );
  });

  test('prefixes a list detail with the last loc segment', () {
    final error = _err({
      'detail': [
        {
          'loc': ['body', 'username'],
          'msg': 'too short',
          'type': 'value_error',
        },
      ],
    });
    expect(apiErrorMessage(error, 'fb'), 'username: too short');
  });

  test('uses the bare msg when the list detail has no loc', () {
    expect(
      apiErrorMessage(
        _err({
          'detail': [
            {'loc': [], 'msg': 'bad'},
          ],
        }),
        'fb',
      ),
      'bad',
    );
  });

  test('falls back for an empty list, missing detail or non-map body', () {
    expect(apiErrorMessage(_err({'detail': []}), 'fb'), 'fb');
    expect(apiErrorMessage(_err({'message': 'x'}), 'fb'), 'fb');
    expect(apiErrorMessage(_err('plain text'), 'fb'), 'fb');
    expect(apiErrorMessage(_err(null), 'fb'), 'fb');
  });

  test('falls back for non-Dio errors', () {
    expect(apiErrorMessage(StateError('boom'), 'fb'), 'fb');
  });

  test('isCancelled and statusOf read the Dio error', () {
    final cancel = DioException.requestCancelled(
      requestOptions: RequestOptions(path: '/x'),
      reason: null,
    );
    expect(isCancelled(cancel), isTrue);
    expect(isCancelled(_err(null, status: 500)), isFalse);
    expect(isCancelled(StateError('x')), isFalse);
    expect(statusOf(_err(null, status: 404)), 404);
    expect(statusOf(cancel), isNull);
    expect(statusOf(StateError('x')), isNull);
  });

  test('rate limited responses get a friendly message', () {
    expect(
      apiErrorMessage(_err({'detail': 'Too many requests'}, status: 429), 'fb'),
      'Too many attempts, try again shortly',
    );
  });

  test('a Google account email collision shows the backend detail', () {
    const detail =
        'An account with this email exists. Log in with your password.';
    expect(
      apiErrorMessage(_err({'detail': detail}, status: 409), 'fb'),
      detail,
    );
  });

  test('needsSignInAgain matches only the re-auth 403', () {
    expect(
      needsSignInAgain(_err({'detail': 'Please sign in again'}, status: 403)),
      isTrue,
    );
    expect(
      needsSignInAgain(
        _err({'detail': 'Please confirm your password'}, status: 403),
      ),
      isFalse,
    );
    expect(
      needsSignInAgain(_err({'detail': 'Please sign in again'}, status: 401)),
      isFalse,
    );
    expect(needsSignInAgain(StateError('x')), isFalse);
  });
}
