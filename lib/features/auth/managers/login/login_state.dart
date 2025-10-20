import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

enum LoginStatus { initial, loading, success, error }

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default("") String phone,
    @Default("") String password,
    @Default(LoginStatus.initial) LoginStatus status,
  }) = _LoginState;
}
