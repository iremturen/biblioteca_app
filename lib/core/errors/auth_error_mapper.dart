import 'package:firebase_auth/firebase_auth.dart';

import '../constants/core_strings.dart';
import 'failure.dart';
import 'failure_message.dart';
import 'username_taken_exception.dart';

/// Kimlik doğrulama ve Firebase hatalarını kullanıcı mesajlarına dönüştürür.
abstract final class AuthErrorMapper {
  AuthErrorMapper._();

  static String message(Object error) {
    if (error is Failure) return FailureMessage.of(error);
    if (error is UsernameTakenException) return CoreStrings.usernameTaken;
    if (error is FirebaseException && error is! FirebaseAuthException) {
      return switch (error.code) {
        'unavailable' ||
        'network-request-failed' ||
        'deadline-exceeded' => CoreStrings.authErrorNetwork,
        'permission-denied' => CoreStrings.profilePermissionDenied,
        _ => CoreStrings.authErrorUnknown,
      };
    }
    if (error is! FirebaseAuthException) return CoreStrings.authErrorUnknown;

    return switch (error.code) {
      'invalid-email' => CoreStrings.authErrorInvalidEmail,
      'user-disabled' => CoreStrings.authErrorUserDisabled,
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => CoreStrings.authErrorInvalidCredential,
      'email-already-in-use' => CoreStrings.authErrorEmailInUse,
      'weak-password' => CoreStrings.authErrorWeakPassword,
      'too-many-requests' => CoreStrings.authErrorTooManyRequests,
      'requires-recent-login' => CoreStrings.authErrorRequiresRecentLogin,
      'network-request-failed' => CoreStrings.authErrorNetwork,
      _ => CoreStrings.authErrorUnknown,
    };
  }
}
