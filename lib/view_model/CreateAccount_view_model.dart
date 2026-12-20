
import 'package:flutter/material.dart';

class CreateAccountViewModel extends ChangeNotifier {

  // Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Form State
  bool obscurePassword = true;
  bool isLoading = false;

  String selectedLanguage = 'EN';

  // Password Strength

  // Password Strength

  int get passwordStrength {
    final password = passwordController.text;

    if (password.isEmpty) return 0;

    int score = 0;

    // Password Length
    if (password.length >= 8) score++;
    if (password.length >= 10) score++;
    if (password.length >= 12) score++;

    // Character Variety
    final hasLowercase = RegExp(r'[a-z]').hasMatch(password);
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    final hasNumber = RegExp(r'[0-9]').hasMatch(password);
    final hasSpecial = RegExp(
      r'[!@#$%^&*(),.?":{}|<>]',
    ).hasMatch(password);

    final varietyCount = [
      hasLowercase,
      hasUppercase,
      hasNumber,
      hasSpecial,
    ].where((value) => value).length;

    if (varietyCount >= 2) score++;

    return score.clamp(0, 4);
  }

  String get passwordStrengthText {
    if (passwordController.text.isEmpty) {
      return 'Use at least 8 characters';
    }

    switch (passwordStrength) {
      case 0:
      case 1:
        return 'Weak - Try a longer password';

      case 2:
        return 'Good - Your password is getting stronger';

      case 3:
        return 'Strong - Great password!';

      default:
        return '';
    }
  }


  // Password Visibility
  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  // Password Listener
  void onPasswordChanged(String value) {
    notifyListeners();
  }

  // Language Selection
  void changeLanguage(String language) {
    selectedLanguage = language;
    notifyListeners();
  }

  // Name Validation
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name';
    }

    return null;
  }

  // Email Validation
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }

    final emailRegex = RegExp(
      r'^[^@]+@[^@]+\.[^@]+$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email';
    }

    return null;
  }

  // Password Validation
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    return null;
  }

  // Create Account
  Future<void> createAccount() async {
    if (isLoading) return;

    isLoading = true;
    notifyListeners();

    try {

      // TODO: Connect Register API here.
      // Send:
      // nameController.text
      // emailController.text
      // passwordController.text
      // selectedLanguage

    } catch (e) {
      debugPrint('Registration Error: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Google Sign Up
  Future<void> signUpWithGoogle() async {

    // TODO: Connect Google Sign In here.

  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }
}
