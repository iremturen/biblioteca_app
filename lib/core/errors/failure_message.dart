import '../constants/core_strings.dart';
import 'failure.dart';

/// Failure türlerini kullanıcıya gösterilecek metinlere eşler.
abstract final class FailureMessage {
  FailureMessage._();

  static String of(Failure failure) {
    return switch (failure) {
      NetworkFailure() => CoreStrings.authErrorNetwork,
      PermissionDeniedFailure() => CoreStrings.profilePermissionDenied,
      UsernameTakenFailure() => CoreStrings.usernameTaken,
      PhotoTooLargeFailure() => CoreStrings.profilePhotoTooLarge,
      UnauthenticatedFailure() ||
      UnknownFailure() => CoreStrings.authErrorUnknown,
      AuthFailure(:final reason) => switch (reason) {
        AuthFailureReason.invalidEmail => CoreStrings.authErrorInvalidEmail,
        AuthFailureReason.userDisabled => CoreStrings.authErrorUserDisabled,
        AuthFailureReason.invalidCredential =>
          CoreStrings.authErrorInvalidCredential,
        AuthFailureReason.emailInUse => CoreStrings.authErrorEmailInUse,
        AuthFailureReason.weakPassword => CoreStrings.authErrorWeakPassword,
        AuthFailureReason.tooManyRequests =>
          CoreStrings.authErrorTooManyRequests,
        AuthFailureReason.requiresRecentLogin =>
          CoreStrings.authErrorRequiresRecentLogin,
        AuthFailureReason.accountCleanupFailed =>
          CoreStrings.authErrorAccountCleanupFailed,
      },
    };
  }
}
