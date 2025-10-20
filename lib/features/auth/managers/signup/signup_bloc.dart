import 'package:ayol_uchun/data/repositories/auth_repository.dart';
import 'package:ayol_uchun/features/auth/managers/signup/signup_event.dart';
import 'package:ayol_uchun/features/auth/managers/signup/signup_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/models/auth/auth_model.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final AuthRepository authRepository;

  SignUpBloc(this.authRepository) : super(const SignUpState()) {
    on<SignUpFirstStepSubmitted>((event, emit) {
      emit(
        state.copyWith(
          firstName: event.firstName,
          lastName: event.lastName,
          email: event.email,
        ),
      );
    });

    on<SignUpPhoneSubmitted>((event, emit) {
      emit(state.copyWith(phoneNumber: event.phoneNumber));
    });

    on<SignUpPasswordSubmitted>((event, emit) async {
      emit(state.copyWith(status: SignUpStatus.loading));

      if (state.firstName == null ||
          state.lastName == null ||
          state.email == null ||
          state.phoneNumber == null ||
          event.password.isEmpty) {
        emit(
          state.copyWith(
            status: SignUpStatus.failure,
            errorMessage: "Iltimos barcha maydonlarni to‘ldiring",
          ),
        );
        return;
      }

      try {
        final model = AuthModel(
          firstName: state.firstName!,
          lastName: state.lastName!,
          email: state.email!,
          phoneNumber: state.phoneNumber!,
          password: event.password,
        );

        final success = await authRepository.signUp(model);

        if (success) {
          emit(state.copyWith(status: SignUpStatus.success));
        } else {
          emit(
            state.copyWith(
              status: SignUpStatus.failure,
              errorMessage: "Ro‘yxatdan o‘tishda xatolik yuz berdi",
            ),
          );
        }
      } catch (e) {
        emit(
          state.copyWith(
            status: SignUpStatus.failure,
            errorMessage: e.toString(),
          ),
        );
      }
    });
  }
}
