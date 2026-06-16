import 'package:flutter/material.dart';
import '../enums/enums.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class LoginController with ChangeNotifier {
  final AuthService _authService;

  AuthState _authState = AuthState.initial;
  String? _errorMessage;
  bool _rememberMe = false;
  bool _passwordVisible = false;
  User? _authenticatedUser;

  LoginController({required AuthService authService})
      : _authService = authService;

  AuthState get authState => _authState;
  String? get errorMessage => _errorMessage;
  bool get rememberMe => _rememberMe;
  bool get passwordVisible => _passwordVisible;
  User? get authenticatedUser => _authenticatedUser;

  void togglePasswordVisibility() {
    _passwordVisible = !_passwordVisible;
    notifyListeners();
  }

  void toggleRememberMe(bool value) {
    _rememberMe = value;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _authState = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _authenticatedUser = await _authService.login(
        email: email,
        password: password,
      );
      _authState = AuthState.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _authState = AuthState.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void resetState() {
    _authState = AuthState.initial;
    _errorMessage = null;
    _passwordVisible = false;
    _authenticatedUser = null;
    notifyListeners();
  }
}
