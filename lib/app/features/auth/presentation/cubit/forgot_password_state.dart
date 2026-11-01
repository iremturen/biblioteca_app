import 'package:freezed_annotation/freezed_annotation.dart';

part 'forgot_password_state.freezed.dart';

enum ForgotPasswordStatus { initial, loading, success, failure }

/// Kimlik doğrulama ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class ForgotPasswordState with _$ForgotPasswordState {
  const ForgotPasswordState._();

  const factory ForgotPasswordState({
    @Default(ForgotPasswordStatus.initial) ForgotPasswordStatus status,
    String? errorMessage,
  }) = _ForgotPasswordState;

  bool get isLoading => status == ForgotPasswordStatus.loading;
}
