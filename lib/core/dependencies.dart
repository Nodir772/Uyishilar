import 'package:ayol_uchun/data/repositories/auth_repository.dart';
import 'package:ayol_uchun/data/repositories/home_repository.dart';
import 'package:ayol_uchun/features/auth/managers/login/login_bloc.dart';
import 'package:ayol_uchun/features/auth/managers/signup/signup_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../features/home/managers/home_bloc.dart';
import '../features/onboarding/managers/onboarding_view_model.dart';
import 'client.dart';

final List<SingleChildWidget> providers = [
  RepositoryProvider(create: (context) => ApiClient()),
  ChangeNotifierProvider(create: (_) => SplashScreenProvider()),
  RepositoryProvider(
    create: (context) => AuthRepository(
      client: context.read<ApiClient>(),
    ),
  ),
  RepositoryProvider(
    create: (context) => HomeRepository(
      client: context.read<ApiClient>(),
    ),
  ),
  BlocProvider(
    lazy: false,
    create: (context) => LoginBloc(
      authRepository: context.read<AuthRepository>(),
    ),
  ),
  BlocProvider(
    create: (context) => SignUpBloc(
      context.read<AuthRepository>(),
    ),
  ),
  BlocProvider(
    create: (context) => HomeBloc(
      context.read<HomeRepository>(),
      context.read<AuthRepository>(),
    ),
  ),
];
