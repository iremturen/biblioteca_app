import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_state.freezed.dart';

enum SignUpStatus { initial, loading, success, failure }

@freezed
abstract class SignUpState with _$SignUpState {
  const SignUpState._();

  const factory SignUpState({
    @Default(SignUpStatus.initial) SignUpStatus status,
    String? errorMessage,
  }) = _SignUpState;

  bool get isLoading => status == SignUpStatus.loading;
}
