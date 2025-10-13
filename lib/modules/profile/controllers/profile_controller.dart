import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../../constants/custom_loader.dart';
import '../../../constants/custom_snackbar.dart';
import '../../../routes/app_pages.dart';

class ProfileController extends GetxController {
  // Observables
  var profileImage = ''.obs;
  var name = ''.obs;
  var email = ''.obs;
  var mobile = ''.obs;
  var userId = ''.obs;
  var address = ''.obs;

  static final box = GetStorage();
  final baseUrl = "https://mannheal.citycross.in/api";

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchProfile();
    });
  }

  // 🚪 Logout
Future<void> logout() async {
  try {
    showCustomLoader();
    final token = box.read('token');

    print("🔹 LOGOUT API CALL");
    print("➡️ URL: $baseUrl/logout");
    print("➡️ Token: $token");

    final response = await http.post(
      Uri.parse('$baseUrl/logout'),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    print("⬅️ RESPONSE STATUS: ${response.statusCode}");
    print("⬅️ RESPONSE BODY: ${response.body}");

    hideCustomLoader();

    final data = response.body.isNotEmpty ? jsonDecode(response.body) : {};

    if (data['status'] == true) {
      // Safely get message
      final message = data['message'] ?? 'Logout successful';
      box.erase();
      showSuccessSnackbar(message);
      Get.offAllNamed(Routes.LOGIN);
      print("✅ LOGOUT SUCCESS: $message");
    } else {
      final message = data['message'] ?? 'Logout failed';
      showErrorSnackbar(message);
      print("⚠️ LOGOUT FAILED: $message");
    }
  } catch (e) {
    hideCustomLoader();
    showErrorSnackbar('Error: $e');
    print("❌ LOGOUT ERROR: $e");
  }
}

  // 🧾 Fetch Profile
Future<void> fetchProfile() async {
  try {
    final token = box.read('token');

    print("🟡 FETCH PROFILE CALLED with token: $token");

    final response = await http.get(
      Uri.parse('$baseUrl/profile'),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    print("🟢 FETCH PROFILE STATUS: ${response.statusCode}");
    print("🟢 FETCH PROFILE RAW BODY: ${response.body}");

    final data = jsonDecode(response.body);

    if (data['status'] == true) {
      // ✅ Correct extraction
      final userData = data['data'] ?? {};

      print("✅ USER DATA: $userData");

      name.value = userData['name'] ?? '';
      email.value = userData['email'] ?? '';
      mobile.value = userData['mobile'] ?? '';
      address.value = userData['address'] ?? '';
      profileImage.value = userData['image_url'] ?? '';
      userId.value = userData['id']?.toString() ?? '';
    } else {
      print("❌ FETCH PROFILE FAILED: ${data['message']}");
      showErrorSnackbar(data['message'] ?? 'Failed to load profile');
    }
  } catch (e) {
    print("❌ FETCH PROFILE ERROR: $e");
    showErrorSnackbar('Error: $e');
  } finally {
    hideCustomLoader();
  }
}

  // ✏️ Update Profile
  Future<void> updateProfile({
    required String name,
    required String email,
    required String mobile,
    required String address,
    File? imageFile,
  }) async {
    try {
      showCustomLoader();
      final token = box.read('token');

      print("🔹 UPDATE PROFILE API CALL");
      print("➡️ URL: $baseUrl/update-profile");
      print("➡️ Token: $token");
      print("➡️ BODY DATA:");
      print("   name: $name");
      print("   email: $email");
      print("   mobile: $mobile");
      print("   address: $address");

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/update-profile'),
      );

      request.fields.addAll({
        'name': name,
        'email': email,
        'mobile': mobile,
        'address': address,
      });

      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      });

      if (imageFile != null) {
        print("📷 Image Selected: ${imageFile.path}");
        request.files.add(await http.MultipartFile.fromPath(
          'image',
          imageFile.path,
        ));
      } else {
        print("⚠️ No image selected, sending data without image.");
      }

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      print("⬅️ RESPONSE STATUS: ${response.statusCode}");
      print("⬅️ RESPONSE BODY: $responseBody");

      var jsonResponse = jsonDecode(responseBody);

      hideCustomLoader();

      if (jsonResponse['status'] == true) {
        showSuccessSnackbar(
            jsonResponse['data']['message'] ?? 'Profile updated successfully');
        print("✅ PROFILE UPDATED SUCCESSFULLY");
        await fetchProfile();
      } else {
        showErrorSnackbar(jsonResponse['message'] ?? 'Failed to update profile');
        print("⚠️ UPDATE PROFILE FAILED: ${jsonResponse['message']}");
      }
    } catch (e) {
      hideCustomLoader();
      showErrorSnackbar('Error: ${e.toString()}');
      print("❌ UPDATE PROFILE ERROR: $e");
    }
  }
}
