import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool isLoading = false;

  String? errorMessage;

  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      errorMessage = null;

      notifyListeners();

      await _authService.login(email, password);

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;

      errorMessage = e.toString();

      notifyListeners();

      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    try {
      isLoading = true;

      errorMessage = null;

      notifyListeners();

      await _authService.register(name, email, password);

      isLoading = false;

      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;

      errorMessage = e.toString();

      notifyListeners();

      return false;
    }
  }
}
