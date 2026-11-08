/// Core doğrulama ve hata akışlarında kullanılan metinleri tutar.
abstract final class CoreStrings {
  CoreStrings._();

  static const authErrorInvalidEmail = 'Invalid email address.';
  static const authErrorUserDisabled = 'This account has been disabled.';
  static const authErrorInvalidCredential = 'Incorrect email or password.';
  static const authErrorEmailInUse =
      'An account with this email already exists.';
  static const authErrorWeakPassword = 'Password is too weak.';
  static const authErrorTooManyRequests =
      'Too many attempts. Please try again later.';
  static const authErrorNetwork = 'Check your internet connection.';
  static const authErrorRequiresRecentLogin =
      'For security, sign out and sign in again, then try once more.';
  static const authErrorUnknown = 'Something went wrong. Please try again.';
  static const authErrorAccountCleanupFailed =
      'Your profile could not be created and the account could not be removed. Try signing in with this email or contact support.';
  static const profilePermissionDenied =
      'You do not have permission to save this profile.';
  static const profilePhotoTooLarge =
      'This photo is too large. Choose a smaller one.';

  static const emailRequired = 'Email is required.';
  static const emailInvalid = 'Enter a valid email.';
  static const passwordRequired = 'Password is required.';
  static const passwordTooShort = 'Password must be at least 6 characters.';
  static const confirmPasswordRequired = 'Please confirm your password.';
  static const passwordsDoNotMatch = 'Passwords do not match.';
  static const firstNameRequired = 'First name is required.';
  static const lastNameRequired = 'Last name is required.';
  static const nameTooLong =
      'First and last name can be at most 40 characters.';
  static const usernameRequired = 'Username is required.';
  static const usernameTooShort = 'Username must be at least 3 characters.';
  static const usernameTooLong = 'Username can be at most 30 characters.';
  static const usernameInvalid = 'Username cannot contain /.';
  static const usernameTaken = 'This username is taken.';
}
