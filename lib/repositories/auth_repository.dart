import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class AuthRepository {
  AuthRepository(this.prefs);
  final SharedPreferences prefs;

  late final _dio = Dio()
    ..options.baseUrl = 'https://reqres.in/api'
    ..options.headers = {'x-api-key': 'reqres-free-v1'};

  Future<String?> login(String email, String password) async {
    try {
      final response = await _dio.post(
        '/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      final token = response.data['token'] as String;
      await prefs.setString('auth_token', token);

      return token;
    } catch (_) {
      return null;
    }
  }

  Future<void> logout() async {
    await _dio.post('/logout');
    await prefs.remove('auth_token');
  }

  String? getLocalToken() {
    return prefs.getString('auth_token');
  }
}
