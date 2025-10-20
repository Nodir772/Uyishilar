import 'package:ayol_uchun/core/routing/routes.dart';
import 'package:ayol_uchun/data/repositories/home_repository.dart';
import 'package:ayol_uchun/features/auth/managers/login/login_bloc.dart';
import 'package:ayol_uchun/features/auth/pages/enter_number_view.dart';
import 'package:ayol_uchun/features/auth/pages/otp_view.dart';
import 'package:ayol_uchun/features/auth/pages/password_view.dart';
import 'package:ayol_uchun/features/auth/pages/sign_up_view.dart';
import 'package:ayol_uchun/features/courses/pages/courses_view.dart';
import 'package:ayol_uchun/features/home/managers/home_bloc.dart';
import 'package:ayol_uchun/features/onboarding/pages/onboarding.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auth_repository.dart';
import '../../features/auth/managers/signup/signup_bloc.dart';
import '../../features/auth/pages/login_view.dart';
import '../../features/home/managers/home_event.dart';
import '../../features/home/pages/home_view.dart';
import '../../main.dart';

final router = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: Routes.login,
  routes: [
    GoRoute(
      path: Routes.onboarding,
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      path: Routes.signUp,
      builder: (context, state) => BlocProvider.value(
        value: context.read<SignUpBloc>(),
        child: SignUpView(),
      ),
    ),
    GoRoute(
      path: Routes.enterNumber,
      builder: (context, state) => BlocProvider.value(
        value: context.read<SignUpBloc>(),
        child: EnterNumberView(),
      ),
    ),
    GoRoute(
      path: Routes.otp,
      builder: (context, state) {
        final phone = state.extra as String? ?? '';
        return OtpView(phoneNumber: phone);
      },
    ),
    GoRoute(
      path: Routes.password,
      builder: (context, state) => BlocProvider.value(
        value: context.read<SignUpBloc>(),
        child: PasswordView(),
      ),
    ),
    GoRoute(
      path: Routes.login,
      builder: (context, state) => BlocProvider(
        create: (context) =>
            LoginBloc(authRepository: context.read<AuthRepository>()),
        child: LoginView(),
      ),
    ),
    GoRoute(
      path: Routes.home,
      builder: (context, state) => BlocProvider(
        create: (context) => HomeBloc(
          context.read<HomeRepository>(),
          context.read<AuthRepository>(),
        )..add(HomeStarted()),
        child: HomeView(),
      ),
    ),

    GoRoute(
      path: Routes.courses,
      builder: (context, state) => CoursesView(),
    ),
  ],
);
