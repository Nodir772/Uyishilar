import 'package:ayol_uchun/core/routing/routes.dart';
import 'package:ayol_uchun/core/secure_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../data/repositories/auth_repository.dart';
import '../main.dart';

class AuthInterceptor extends Interceptor {
  final Dio _dio;

  AuthInterceptor(this._dio);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await SecureStorage.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final context = navigatorKey.currentContext;

    if (err.response?.statusCode == 401 && context != null) {
      final authRepository = context.read<AuthRepository>();
      final refreshed = await authRepository.refreshToken();
      if (refreshed) {
        final jwt = await SecureStorage.getToken();
        err.requestOptions.headers['Authorization'] = "Bearer $jwt";
        final cloneReq = await _dio.request(
          err.requestOptions.baseUrl + err.requestOptions.path,
          options: Options(
            method: err.requestOptions.method,
            headers: err.requestOptions.headers,
          ),
          data: err.requestOptions.data,
          queryParameters: err.requestOptions.queryParameters,
        );
        return handler.resolve(cloneReq);
      } else {
        await authRepository.logOut();
        context.go(Routes.login);
        return handler.reject(err);
      }
    }
    handler.next(err);
  }
}
