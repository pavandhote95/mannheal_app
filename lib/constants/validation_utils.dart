import 'custom_snackbar.dart';

class ValidationService {
  bool validateFields({
    String? fullName,
    String? email,
    required String phoneNumber,
    required String password,
    String? confirmPassword,
  }) {
    if (fullName != null && fullName.isEmpty) {
      showErrorSnackbar('Please enter your full name');
      return false;
    }

    if (email != null) {
      if (email.isEmpty) {
        showErrorSnackbar('Please enter your email');
        return false;
      }

      if (!_isValidEmail(email)) {
        showErrorSnackbar('Please enter a valid email address');
        return false;
      }
    }

    if (phoneNumber.isEmpty) {
      showErrorSnackbar('Please enter your phone number');
      return false;
    }

    if (password.isEmpty) {
      showErrorSnackbar('Please enter a password');
      return false;
    }

    if (password.length < 6) {
      showErrorSnackbar('Password must be at least 6 characters');
      return false;
    }

    if (confirmPassword != null && password != confirmPassword) {
      showErrorSnackbar('Passwords do not match');
      return false;
    }

    return true;
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$',
      caseSensitive: false,
    );
    return emailRegex.hasMatch(email);
  }
}
