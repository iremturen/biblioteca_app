import '../../app/common/constants/app_strings.dart';

abstract final class AppValidators {
  AppValidators._();

  static const int minPasswordLength = 6;
  static const int minUsernameLength = 3;
  static const int maxUsernameLength = 30;
  static const int maxNameLength = 40;

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static bool isValidEmail(String? value) =>
      value != null && _emailPattern.hasMatch(value.trim());

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.emailRequired;
    if (!isValidEmail(value)) return AppStrings.emailInvalid;
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return AppStrings.passwordRequired;
    if (value.length < minPasswordLength) return AppStrings.passwordTooShort;
    return null;
  }

  static String? validateSignInPassword(String? value) {
    if (value == null || value.isEmpty) return AppStrings.passwordRequired;
    return null;
  }

  static String? validateFirstName(String? value) =>
      _validatePersonName(value, requiredMessage: AppStrings.firstNameRequired);

  static String? validateLastName(String? value) =>
      _validatePersonName(value, requiredMessage: AppStrings.lastNameRequired);

  static String? _validatePersonName(
    String? value, {
    required String requiredMessage,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return requiredMessage;
    if (trimmed.length > maxNameLength) return AppStrings.nameTooLong;
    return null;
  }

  static String? validateUsername(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return AppStrings.usernameRequired;
    if (trimmed.contains('/')) return AppStrings.usernameInvalid;
    if (trimmed.length < minUsernameLength) return AppStrings.usernameTooShort;
    if (trimmed.length > maxUsernameLength) return AppStrings.usernameTooLong;
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return AppStrings.confirmPasswordRequired;
    }
    if (value != password) return AppStrings.passwordsDoNotMatch;
    return null;
  }
}
