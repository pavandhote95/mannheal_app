import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../Apiservices/api.dart';
import '../../../constants/custom_loader.dart';
import '../../../constants/custom_snackbar.dart';
import '../../../routes/app_pages.dart';

class ProfileController extends GetxController {
  // Form field observables
  var profileImage = ''.obs;
  var name = ''.obs;
  var email = ''.obs;
  var mobile = ''.obs;
  var userId = ''.obs;
  var address = ''.obs;
  static final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    // Delay execution until after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchProfile();
    });
  }

  Future<void> logout() async {
    try {
      showCustomLoader();

      // No body needed; just pass empty map
      final response = await ApiService.post('logout', {});

      hideCustomLoader();

      if (response['status'] == true) {
        // Clear storage or navigate to login
        final box = GetStorage();
        box.erase(); // or remove specific keys

        showSuccessSnackbar(response['data']['message'] ?? 'Logout successful');
        Get.offAllNamed(Routes.LOGIN);
      } else {
        showErrorSnackbar(response['message'] ?? 'Logout failed');
      }
    } catch (e) {
      hideCustomLoader();
      showErrorSnackbar('An error occurred: ${e.toString()}');
    }
  }


  Future<void> updateProfile({
    required String name,
    required String email,
    required String mobile,
    required String address,
    File? imageFile,
  }) async {
    try {
      showCustomLoader();

      final response = await ApiService.multipartPost(
        endpoint: 'update-profile',
        fields: {
          'name': name,
          'email': email,
          'mobile': mobile,
          'address': address,
        },
        imageFile: imageFile, // Can be null
      );

      hideCustomLoader();

      if (response['status'] == true) {
        showSuccessSnackbar(response['data']['message'] ?? 'Profile updated successfully');
        fetchProfile(); // Refresh UI
      } else {
        showErrorSnackbar(response['message'] ?? 'Failed to update profile');
      }
    } catch (e) {
      hideCustomLoader();
      showErrorSnackbar('Error: ${e.toString()}');
    }
  }

  Future<void> fetchProfile() async {
    try {

      final response = await ApiService.get('profile');

      if (response['status'] == true) {
        final userData = response['data']['data']['user'] ?? {};
        name.value = userData['name'] ?? '';
        email.value = userData['email'] ?? '';
        mobile.value = userData['mobile'] ?? '';
        address.value = userData['address'] ?? '';
        profileImage.value = userData['image_url'] ?? '';
        userId.value = userData['id']?.toString() ?? '';
      } else {
        showErrorSnackbar(response['message'] ?? 'Failed to load profile');
      }
    } catch (e) {
      showErrorSnackbar('An error occurred: ${e.toString()}');
    }
    hideCustomLoader();

  }
}