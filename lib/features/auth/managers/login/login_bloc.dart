import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/repositories/auth_repository.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  LoginBloc({required this.authRepository}) : super(const LoginState()) {
    on<LoginCredentialsChanged>((event, emit) {
      emit(
        state.copyWith(
          phone: event.phone,
          password: event.password,
        ),
      );
    });

    on<LoginButtonPressed>((event, emit) async {
      emit(state.copyWith(status: LoginStatus.loading));

      final isSuccess = await authRepository.login(event.phone, event.password);
      if (isSuccess) {
        emit(state.copyWith(status: LoginStatus.success));
      } else {
        emit(state.copyWith(status: LoginStatus.error));
      }
    });
  }
}
