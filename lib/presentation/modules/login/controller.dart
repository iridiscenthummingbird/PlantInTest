import 'package:flutter/material.dart';

import '../../../core/injector/injector.dart';
import '../../../services/auth_service.dart';

class LoginController extends ChangeNotifier {
  final _authService = injector<AuthService>();

  final emailController = TextEditingController(text: 'eve.holt@reqres.in');
  final passwordController = TextEditingController();

  Future<void> login() async {
    _authService.login(emailController.text, passwordController.text);
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
