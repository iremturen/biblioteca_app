sealed class Failure {
  const Failure();
}

final class NetworkFailure extends Failure {
  const NetworkFailure();
}

final class PermissionDeniedFailure extends Failure {
  const PermissionDeniedFailure();
}

final class UsernameTakenFailure extends Failure {
  const UsernameTakenFailure();
}

final class PhotoTooLargeFailure extends Failure {
  const PhotoTooLargeFailure();
}

final class UnauthenticatedFailure extends Failure {
  const UnauthenticatedFailure();
}

final class UnknownFailure extends Failure {
  const UnknownFailure();
}
