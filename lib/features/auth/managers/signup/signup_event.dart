sealed class SignUpEvent {}

class SignUpFirstStepSubmitted extends SignUpEvent {
  final String firstName;
  final String lastName;
  final String email;

  SignUpFirstStepSubmitted(this.firstName, this.lastName, this.email);
}

class SignUpPhoneSubmitted extends SignUpEvent {
  final String phoneNumber;

  SignUpPhoneSubmitted(this.phoneNumber);
}

class SignUpPasswordSubmitted extends SignUpEvent {
  final String password;

  SignUpPasswordSubmitted(this.password);
}
