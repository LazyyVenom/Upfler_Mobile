import 'package:upfler_mobile/core/session/session_controller.dart';

class FakeSession extends SessionController {
  FakeSession(this._initial);

  final SessionState _initial;

  @override
  SessionState build() => _initial;
}
