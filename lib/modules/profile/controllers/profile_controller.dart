import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mannheal/constants/my_toast.dart';
import '../../../Apiservices/api.dart';
import '../../../constants/custom_loader.dart';
// ✅ import your toast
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

        if (Get.context != null) {
          CustomToast.showSuccess(Get.context!, response['data']['message'] ?? 'Logout successful', isTop: true);
        }
        Get.offAllNamed(Routes.LOGIN);
      } else {
        if (Get.context != null) {
          CustomToast.showError(Get.context!, response['message'] ?? 'Logout failed', isTop: true);
        }
      }
    } catch (e) {
      hideCustomLoader();
      if (Get.context != null) {
        CustomToast.showError(Get.context!, 'An error occurred: ${e.toString()}', isTop: true);
      }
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
        if (Get.context != null) {
          CustomToast.showSuccess(Get.context!, response['data']['message'] ?? 'Profile updated successfully', isTop: true);
        }
        fetchProfile(); // Refresh UI
      } else {
        if (Get.context != null) {
          CustomToast.showError(Get.context!, response['message'] ?? 'Failed to update profile', isTop: true);
        }
      }
    } catch (e) {
      hideCustomLoader();
      if (Get.context != null) {
        CustomToast.showError(Get.context!, 'Error: ${e.toString()}', isTop: true);
      }
    }
  }

  Future<void> fetchProfile() async {
    try {
      showCustomLoader();

      final response = await ApiService.get('profile');

      hideCustomLoader();

      if (response['status'] == true) {
        final userData = response['data']['data']['user'] ?? {};
        name.value = userData['name'] ?? '';
        email.value = userData['email'] ?? '';
        mobile.value = userData['mobile'] ?? '';
        address.value = userData['address'] ?? '';
        profileImage.value = userData['image_url'] ?? '';
        userId.value = userData['id']?.toString() ?? '';
      } else {
        if (Get.context != null) {
          CustomToast.showError(Get.context!, response['message'] ?? 'Failed to load profile', isTop: true);
        }
      }
    } catch (e) {
      if (Get.context != null) {
        CustomToast.showError(Get.context!, 'An error occurred: ${e.toString()}', isTop: true);
      }
    }
  }
}
