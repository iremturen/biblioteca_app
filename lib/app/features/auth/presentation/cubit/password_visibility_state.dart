import 'package:freezed_annotation/freezed_annotation.dart';

part 'password_visibility_state.freezed.dart';

/// Kimlik doğrulama ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class PasswordVisibilityState with _$PasswordVisibilityState {
  const factory PasswordVisibilityState({
    @Default(false) bool passwordVisible,
    @Default(false) bool confirmPasswordVisible,
  }) = _PasswordVisibilityState;
}
