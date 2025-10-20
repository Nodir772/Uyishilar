import 'package:ayol_uchun/data/models/categories/categories_model.dart';
import 'package:ayol_uchun/data/models/courses/course_model.dart';
import 'package:ayol_uchun/data/models/interview/interview_model.dart';
import 'package:ayol_uchun/data/models/social_accounts/social_accounts_model.dart';
import 'package:ayol_uchun/data/models/user/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

enum HomeStatus { initial, loading, loaded, failure }

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(HomeStatus.initial) HomeStatus status,
    @Default([]) List<CategoryModel> categories,
    @Default([]) List<CourseModel> courses,
    @Default([]) List<InterviewModel> interviews,
    @Default([]) List<SocialAccountModel> socialAccounts,
    required UserModel? user,
    String? errorMessage,
  }) = _HomeState;

  factory HomeState.initial() => HomeState(
    status: HomeStatus.initial,
    categories: [],
    courses: [],
    interviews: [],
    socialAccounts: [],
    user: null,
  );
}

