import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mannheal/constants/custom_loader.dart';
// ✅ import your toast
import 'package:mannheal/constants/my_toast.dart';
import '../../../routes/app_pages.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController {
  final isLoading = false.obs;

  // Controllers & FocusNodes
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    phoneFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }

  // 🔹 Login Function
  Future<void> login(BuildContext context) async {
    final phone = phoneController.text.trim();
    final password = passwordController.text.trim();

    // Validation
    if (phone.isEmpty || password.isEmpty) {
      CustomToast.showError(context, "Please enter phone number and password", isTop: true);
      return;
    }

    isLoading.value = true;
    showCustomLoader();

    try {
      final response = await http.post(
        Uri.parse('https://mannheal.citycross.in/api/login'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({'mobile': phone, 'password': password}),
      );

      hideCustomLoader();
      isLoading.value = false;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final box = GetStorage();

        box.write('token', data['token'] ?? '');
        box.write('is_logged_in', true);

        Get.offAllNamed(Routes.BOTTOMBAR);

        // ✅ Success Toast
        CustomToast.showSuccess(context, "Login Successful!", isTop: false);
      } else {
        // ✅ Failure Toast
        CustomToast.showError(context, "Invalid credentials or server error", isTop: false);
      }
    } catch (e) {
      hideCustomLoader();
      isLoading.value = false;

      // ✅ Error Toast
      CustomToast.showError(context, "Something went wrong: $e", isTop: true);
    }
  }
}
