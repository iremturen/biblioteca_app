import '../../app/common/constants/app_strings.dart';
import 'failure.dart';

abstract final class FailureMessage {
  FailureMessage._();

  static String of(Failure failure) {
    return switch (failure) {
      NetworkFailure() => AppStrings.authErrorNetwork,
      PermissionDeniedFailure() => AppStrings.profilePermissionDenied,
      UsernameTakenFailure() => AppStrings.usernameTaken,
      PhotoTooLargeFailure() => AppStrings.profilePhotoTooLarge,
      UnauthenticatedFailure() ||
      UnknownFailure() => AppStrings.authErrorUnknown,
    };
  }
}
