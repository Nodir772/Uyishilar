import 'package:ayol_uchun/core/interceptor.dart';
import 'package:ayol_uchun/core/secure_storage.dart';
import 'package:dio/dio.dart';

import '../data/models/auth/auth_model.dart';

class ApiClient {
  late final Dio dio;

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: "http://192.168.100.59:8888/api/v1",
        validateStatus: (status) => true,
      ),
    );
    dio.interceptors.add(AuthInterceptor(dio));
  }

  Future<void> signUp(AuthModel model) async {
    final response = await dio.post(
      "/auth/register",
      data: model.toJson(),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(
        "Ro'yxatdan o'tish muvaffaqiyatsiz: ${response.statusCode} | ${response.data}",
      );
    }
  }

  Future<String> login(String login, String password) async {
    final response = await dio.post(
      "/auth/login",
      data: {
        "login": login,
        "password": password,
      },
    );

    print("Login javobi: ${response.data}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = response.data;

      if (data is Map<String, dynamic> && data['accessToken'] != null) {
        return data['accessToken'] as String;
      } else {
        throw Exception("Token mavjud emas yoki noto‘g‘ri formatda");
      }
    } else {
      throw Exception(
        "Login muvaffaqiyatsiz: ${response.statusCode} | ${response.data}",
      );
    }
  }

  Future<Map<String, dynamic>> fetchUser() async {
    final token = await SecureStorage.getToken();
    print('Token fetchUser: $token');
    final response = await dio.get(
      '/auth/me',
      options: Options(
        headers: {'Authorization': 'Bearer $token'},
      ),
    );
    print('fetchUser response: ${response.data}');
    return response.data;
  }


  Future<T> genericGetRequest<T>(
    String path, {
    Map<String, dynamic>? queryParams,
  }) async {
    final response = await dio.get(path, queryParameters: queryParams);
    if (response.statusCode == 200) {
      return response.data as T;
    } else {
      throw Exception("GET: $path | ${response.statusCode} | ${response.data}");
    }
  }
}
