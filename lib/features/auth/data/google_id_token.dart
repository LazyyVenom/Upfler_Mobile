import 'package:google_sign_in/google_sign_in.dart';
import 'package:upfler_mobile/core/config/env.dart';

Future<void>? _initialization;

Future<String?> requestGoogleIdToken() async {
  final signIn = GoogleSignIn.instance;
  try {
    await (_initialization ??= signIn.initialize(
      serverClientId: Env.googleServerClientId,
    ));
    final account = await signIn.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      throw StateError('Google did not return an ID token');
    }
    return idToken;
  } on GoogleSignInException catch (error) {
    if (error.code == GoogleSignInExceptionCode.canceled) {
      return null;
    }
    rethrow;
  }
}
