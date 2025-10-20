import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_state.freezed.dart';

enum SignUpStatus { initial, loading, success, failure }

@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState({
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? password,
    @Default(SignUpStatus.initial) SignUpStatus status,
    String? errorMessage,
  }) = _SignUpState;
}
