import 'package:flutter/material.dart';
import '../model/user_model.dart';

class LoginViewModel extends ChangeNotifier {
  // Controllers for text fields
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // State variables
  bool isLoading = false;
  String errorMessage = '';
  User? user;

  /// Login function without API (hardcoded credentials)
  Future<bool> login(String emailOrMobile, String password) async {
    isLoading = true;
    errorMessage = '';
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // simulate network delay

    // Hardcoded credentials
    const hardcodedEmail = 'admin@gmail.com';
    const hardcodedPassword = '123456';

    if (emailOrMobile.trim() == hardcodedEmail &&
        password.trim() == hardcodedPassword) {
      user = User(
        userId: '1',
        username: 'admin',
        email: hardcodedEmail,
        mobile: '9876543210',
        roleId: '1',
        role: 'ADMIN',
        isActive: '1',
        createdAt: DateTime.now().toString(),
      );
      isLoading = false;
      notifyListeners();
      return true;
    } else {
      errorMessage = 'Invalid email or password';
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

