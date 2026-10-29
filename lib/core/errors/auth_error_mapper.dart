import 'package:firebase_auth/firebase_auth.dart';

import '../../app/common/constants/app_strings.dart';
import 'failure.dart';
import 'failure_message.dart';
import 'username_taken_exception.dart';

abstract final class AuthErrorMapper {
  AuthErrorMapper._();

  static String message(Object error) {
    if (error is Failure) return FailureMessage.of(error);
    if (error is UsernameTakenException) return AppStrings.usernameTaken;
    if (error is FirebaseException && error is! FirebaseAuthException) {
      return switch (error.code) {
        'unavailable' ||
        'network-request-failed' ||
        'deadline-exceeded' => AppStrings.authErrorNetwork,
        'permission-denied' => AppStrings.profilePermissionDenied,
        _ => AppStrings.authErrorUnknown,
      };
    }
    if (error is! FirebaseAuthException) return AppStrings.authErrorUnknown;

    return switch (error.code) {
      'invalid-email' => AppStrings.authErrorInvalidEmail,
      'user-disabled' => AppStrings.authErrorUserDisabled,
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => AppStrings.authErrorInvalidCredential,
      'email-already-in-use' => AppStrings.authErrorEmailInUse,
      'weak-password' => AppStrings.authErrorWeakPassword,
      'too-many-requests' => AppStrings.authErrorTooManyRequests,
      'requires-recent-login' => AppStrings.authErrorRequiresRecentLogin,
      'network-request-failed' => AppStrings.authErrorNetwork,
      _ => AppStrings.authErrorUnknown,
    };
  }
}
