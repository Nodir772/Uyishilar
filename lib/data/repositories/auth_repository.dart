import '../../../core/secure_storage.dart';
import '../../core/client.dart';
import '../models/auth/auth_model.dart';
import '../models/user/user_model.dart';

class AuthRepository {
  final ApiClient client;

  AuthRepository({required this.client});

  String? jwt;

  Future<bool> signUp(AuthModel model) async {
    try {
      await client.signUp(model);
      return true;
    } catch (e) {
      print("AuthRepository signUp xatosi: $e");
      return false;
    }
  }

  Future<bool> login(String login, String password) async {
    try {
      jwt = await client.login(login, password);
      print("Olingan JWT: $jwt");

      if (jwt == null || jwt!.isEmpty) {
        return false;
      }

      await SecureStorage.deleteCredentials();
      await SecureStorage.deleteToken();
      await SecureStorage.saveToken(jwt!);
      await SecureStorage.saveCredentials(login, password);

      return true;
    } catch (e) {
      print("AuthRepository login xatosi: $e");
      return false;
    }
  }

  Future<void> logOut() async {
    await SecureStorage.deleteCredentials();
    await SecureStorage.deleteToken();
  }

  Future<bool> refreshToken() async {
    final credentials = await SecureStorage.getCredentials();
    if (credentials['login'] == null || credentials['password'] == null) {
      return false;
    }
    jwt = await client.login(credentials['login']!, credentials['password']!);
    if (jwt == null || jwt!.isEmpty) return false;
    await SecureStorage.deleteToken();
    await SecureStorage.saveToken(jwt!);
    return true;
  }

  Future<UserModel>getUser()async{
    final rawUser = await client.fetchUser();
    return UserModel.fromJson(rawUser);
  }
}
