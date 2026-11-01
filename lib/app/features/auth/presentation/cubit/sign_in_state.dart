import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_state.freezed.dart';

enum SignInStatus { initial, loading, success, emailNotVerified, failure }

/// Kimlik doğrulama ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class SignInState with _$SignInState {
  const SignInState._();

  const factory SignInState({
    @Default(SignInStatus.initial) SignInStatus status,
    String? errorMessage,
  }) = _SignInState;

  bool get isLoading => status == SignInStatus.loading;
}
