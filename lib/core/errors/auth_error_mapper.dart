import 'package:firebase_auth/firebase_auth.dart';

import '../../app/common/constants/app_strings.dart';

abstract final class AuthErrorMapper {
  AuthErrorMapper._();

  static String message(Object error) {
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
