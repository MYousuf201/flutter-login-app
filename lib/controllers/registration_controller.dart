import 'package:flutter/material.dart';
import '../enums/enums.dart';
import '../services/auth_service.dart';

class RegistrationController with ChangeNotifier {
  final AuthService _authService;

  AuthState _authState = AuthState.initial;
  String? _errorMessage;
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;
  Gender? _selectedGender;

  RegistrationController({required AuthService authService})
      : _authService = authService;

  AuthState get authState => _authState;
  String? get errorMessage => _errorMessage;
  bool get passwordVisible => _passwordVisible;
  bool get confirmPasswordVisible => _confirmPasswordVisible;
  Gender? get selectedGender => _selectedGender;

  void togglePasswordVisibility() {
    _passwordVisible = !_passwordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _confirmPasswordVisible = !_confirmPasswordVisible;
    notifyListeners();
  }

  void setGender(Gender? gender) {
    _selectedGender = gender;
    notifyListeners();
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    required Gender? gender,
  }) async {
    _authState = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      if (fullName.isEmpty ||
          email.isEmpty ||
          password.isEmpty ||
          confirmPassword.isEmpty ||
          gender == null) {
        _authState = AuthState.error;
        _errorMessage = 'All fields are required';
        notifyListeners();
        return false;
      }

      if (password != confirmPassword) {
        _authState = AuthState.error;
        _errorMessage = 'Passwords do not match';
        notifyListeners();
        return false;
      }

      await _authService.register(
        fullName: fullName,
        email: email,
        password: password,
        gender: gender.displayName,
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
    _confirmPasswordVisible = false;
    _selectedGender = null;
    notifyListeners();
  }
}
