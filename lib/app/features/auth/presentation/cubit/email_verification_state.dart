import 'package:freezed_annotation/freezed_annotation.dart';

part 'email_verification_state.freezed.dart';

enum EmailVerificationStatus {
  initial,
  loading,
  emailSent,
  verified,
  notVerified,
  failure,
}

/// Kimlik doğrulama ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class EmailVerificationState with _$EmailVerificationState {
  const EmailVerificationState._();

  const factory EmailVerificationState({
    @Default(EmailVerificationStatus.initial) EmailVerificationStatus status,
    String? errorMessage,
  }) = _EmailVerificationState;

  bool get isLoading => status == EmailVerificationStatus.loading;
}
