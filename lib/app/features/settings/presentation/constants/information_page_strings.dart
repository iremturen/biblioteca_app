part of '../settings_presentation_imports.dart';

abstract final class InformationPageStrings {
  InformationPageStrings._();

  static const emailLabel = 'Email';
  static const phoneLabel = 'Phone';

  // Example contact details, not a real support channel.
  static const supportEmail = 'support@example.com';
  static const supportPhone = '+1 (202) 555-0147';
  static const supportDetailsBody =
      '$emailLabel: $supportEmail\n$phoneLabel: $supportPhone';
}
