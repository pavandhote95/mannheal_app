import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mannheal/constants/custom_loader.dart';
import '../../../routes/app_pages.dart';
import 'package:http/http.dart' as http;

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

  Future<void> login() async {
    if (phoneController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter phone number and password');
      return;
    }

    isLoading.value = true;
       showCustomLoader();

    try {
      final response = await http.post(
        Uri.parse('https://mannheal.citycross.in/api/login'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'mobile': phoneController.text,
          'password': passwordController.text,
        }),
      );
     

      isLoading.value = false;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final box = GetStorage();
        box.write('token', data['token']);
        Get.offAllNamed(Routes.BOTTOMBAR);
      } else {
        Get.snackbar('Login Failed', 'Invalid credentials or server error');
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Something went wrong');
    }
  }
}
