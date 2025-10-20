import 'package:ayol_uchun/data/repositories/home_repository.dart';
import 'package:ayol_uchun/features/home/managers/home_event.dart';
import 'package:ayol_uchun/features/home/managers/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/auth_repository.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepository;
  final AuthRepository authRepository;

  HomeBloc(this.homeRepository, this.authRepository)
    : super(HomeState.initial()) {
    on<HomeStarted>(_onStarted);
  }

  Future<void> _onStarted(HomeStarted event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.loading));

    try {
      final user = await authRepository.getUser();
      final categories = await homeRepository.getCategories();
      final courses = await homeRepository.getCourses();
      final interviews = await homeRepository.getInterviews();
      final socialAccounts = await homeRepository.getSocialAccounts();

      emit(
        state.copyWith(
          status: HomeStatus.loaded,
          user: user,
          categories: categories,
          courses: courses,
          interviews: interviews,
          socialAccounts: socialAccounts,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: HomeStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
