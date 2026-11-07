/// İşlem başarısızlıklarını uygulama içinde ortak biçimde temsil eder.
sealed class Failure {
  const Failure();
}

/// Ağ bağlantısı nedeniyle tamamlanamayan işlemi temsil eder.
final class NetworkFailure extends Failure {
  const NetworkFailure();
}

/// Yetki reddi nedeniyle tamamlanamayan işlemi temsil eder.
final class PermissionDeniedFailure extends Failure {
  const PermissionDeniedFailure();
}

/// Kullanıcı adı kullanımda olduğunda oluşan hatayı temsil eder.
final class UsernameTakenFailure extends Failure {
  const UsernameTakenFailure();
}

/// İzin verilen boyutu aşan profil fotoğrafı hatasını temsil eder.
final class PhotoTooLargeFailure extends Failure {
  const PhotoTooLargeFailure();
}

/// Geçerli oturum bulunmadığında oluşan hatayı temsil eder.
final class UnauthenticatedFailure extends Failure {
  const UnauthenticatedFailure();
}

/// Sınıflandırılamayan işlem hatasını temsil eder.
final class UnknownFailure extends Failure {
  const UnknownFailure([this.details]);

  final String? details;
}

enum AuthFailureReason {
  invalidEmail,
  userDisabled,
  invalidCredential,
  emailInUse,
  weakPassword,
  tooManyRequests,
  requiresRecentLogin,
  accountCleanupFailed,
}

/// Kimlik doğrulama işlemine özgü hata nedenini taşır.
final class AuthFailure extends Failure {
  const AuthFailure(this.reason);

  final AuthFailureReason reason;
}
