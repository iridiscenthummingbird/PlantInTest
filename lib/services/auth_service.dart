import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../repositories/auth_repository.dart';

@singleton
class AuthService extends ChangeNotifier {
  AuthService(
    this._repository,
  ) {
    _restoreLocalToken();
  }

  final AuthRepository _repository;

  String? token;

  bool get isAuthorized => token != null;

  Future<void> login(String email, String password) async {
    final token = await _repository.login(email, password);
    this.token = token;
    notifyListeners();
  }

  Future<void> logout() async {
    token = null;
    _repository.logout();
    notifyListeners();
  }

  void _restoreLocalToken() {
    final token = _repository.getLocalToken();
    if (token == null) return;
    this.token = token;
    notifyListeners();
  }
}
