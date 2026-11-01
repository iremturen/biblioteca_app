import '../constants/core_strings.dart';

/// Form alanları için ortak girdi doğrulama kurallarını uygular.
abstract final class FormValidators {
  FormValidators._();

  static const int minPasswordLength = 6;
  static const int minUsernameLength = 3;
  static const int maxUsernameLength = 30;
  static const int maxNameLength = 40;

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static bool isValidEmail(String? value) =>
      value != null && _emailPattern.hasMatch(value.trim());

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return CoreStrings.emailRequired;
    if (!isValidEmail(value)) return CoreStrings.emailInvalid;
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return CoreStrings.passwordRequired;
    if (value.length < minPasswordLength) return CoreStrings.passwordTooShort;
    return null;
  }

  static String? validateSignInPassword(String? value) {
    if (value == null || value.isEmpty) return CoreStrings.passwordRequired;
    return null;
  }

  static String? validateFirstName(String? value) => _validatePersonName(
    value,
    requiredMessage: CoreStrings.firstNameRequired,
  );

  static String? validateLastName(String? value) =>
      _validatePersonName(value, requiredMessage: CoreStrings.lastNameRequired);

  static String? _validatePersonName(
    String? value, {
    required String requiredMessage,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return requiredMessage;
    if (trimmed.length > maxNameLength) return CoreStrings.nameTooLong;
    return null;
  }

  static String? validateUsername(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return CoreStrings.usernameRequired;
    if (trimmed.contains('/')) return CoreStrings.usernameInvalid;
    if (trimmed.length < minUsernameLength) {
      return CoreStrings.usernameTooShort;
    }
    if (trimmed.length > maxUsernameLength) return CoreStrings.usernameTooLong;
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return CoreStrings.confirmPasswordRequired;
    }
    if (value != password) return CoreStrings.passwordsDoNotMatch;
    return null;
  }
}
