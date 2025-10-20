sealed class LoginEvent {}

class LoginCredentialsChanged extends LoginEvent {
  final String phone;
  final String password;

  LoginCredentialsChanged({required this.phone, required this.password});
}

class LoginButtonPressed extends LoginEvent {
  final String phone;
  final String password;

  LoginButtonPressed({required this.phone, required this.password});
}
