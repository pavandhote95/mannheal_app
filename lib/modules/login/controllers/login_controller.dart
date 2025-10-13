import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:mannheal/constants/custom_loader.dart';
import 'package:mannheal/constants/Colors.dart';
import 'package:mannheal/constants/my_toast.dart';
// ✅ import your toast file
import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  final isLoading = false.obs;

  final phoneFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  late TextEditingController phoneController;
  late TextEditingController passwordController;

  @override
  void onInit() {
    super.onInit();
    phoneController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    phoneFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }

Future<void> login(BuildContext context) async {
  final phone = phoneController.text.trim();
  final password = passwordController.text.trim();

  // ✅ Basic validation
  if (phone.isEmpty || password.isEmpty) {
    CustomToast.showError(context, 'Please enter phone number and password');
    return;
  }

  if (password.length < 8) {
    CustomToast.showError(context, 'Password must be at least 8 characters long');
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

    final data = jsonDecode(response.body);

    // ✅ Handle successful login
    if (response.statusCode == 200 && data['token'] != null) {
      final box = GetStorage();
      box.write('token', data['token']);
      box.write('is_logged_in', true);

      // ✅ Hide loader before showing toast
      hideCustomLoader();
      isLoading.value = false;

      // ✅ Show success message briefly
      CustomToast.showSuccess(context, 'Login Successful');

      // ✅ Wait a bit so user can see toast
      await Future.delayed(const Duration(milliseconds: 800));

      // ✅ Then navigate and ensure loader is gone
      if (Get.isOverlaysOpen) {
        Get.back(closeOverlays: true);
      }
      Get.offAllNamed(Routes.BOTTOMBAR);
      return;
    }

    // ✅ Handle invalid credentials
    if (response.statusCode == 400 || response.statusCode == 440 || data['status'] == false) {
      hideCustomLoader();
      isLoading.value = false;
      CustomToast.showError(context, data['message'] ?? 'Invalid mobile number or password');
      return;
    }

    // ✅ Handle other unexpected errors
    hideCustomLoader();
    isLoading.value = false;
    CustomToast.showError(context, data['message'] ?? 'Something went wrong. Please try again.');
  } catch (e) {
    hideCustomLoader();
    isLoading.value = false;
    CustomToast.showError(context, 'Something went wrong: $e');
  } finally {
    // ✅ Ensure loader is closed no matter what
    hideCustomLoader();
    isLoading.value = false;
  }
}

}