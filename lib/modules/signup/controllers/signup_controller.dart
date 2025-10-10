import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mannheal/all_url/url.dart';
import 'package:mannheal/constants/my_toast.dart';
import '../../../Apiservices/api.dart';
import '../../../constants/custom_loader.dart';
import '../../../constants/validation_utils.dart';
import '../../../routes/app_pages.dart';
import '../../login/controllers/login_controller.dart';

class SignupController extends GetxController {
  // Reactive fields
  final fullName = ''.obs;
  final email = ''.obs;
  final phoneNumber = ''.obs;
  final password = ''.obs;
  final confirmPassword = ''.obs;

  final ValidationService _validationService = ValidationService();

  // 🔹 Sign Up Logic
  Future<void> signUp() async {
    try {
      if (!_validationService.validateFields(
        fullName: fullName.value.trim(),
        email: email.value.trim(),
        phoneNumber: phoneNumber.value.trim(),
        password: password.value,
        confirmPassword: confirmPassword.value,
      )) return;

      showCustomLoader();

      final requestBody = {
        "name": fullName.value.trim(),
        "email": email.value.trim(),
        "mobile": phoneNumber.value.trim(),
        "password": password.value,
        "password_confirmation": confirmPassword.value,
      };

      final response = await ApiService.post(ApiUrls.register, requestBody);

      hideCustomLoader();

      if (response['status'] == true) {
        _handleSuccess(response['data']);
      } else {
        if (Get.context != null) {
          CustomToast.showError(Get.context!, response['message'] ?? 'Registration failed', isTop: true);
        }
      }
    } catch (e) {
      hideCustomLoader();
      if (Get.context != null) {
        CustomToast.showError(Get.context!, 'Error: ${e.toString()}', isTop: true);
      }
    }
  }

  // 🔹 Handle successful registration
  void _handleSuccess(Map<String, dynamic> data) {
    final box = GetStorage();
    final userData = data['user'] ?? {};

    box.write('token', data['token'] ?? '');
    box.write('user_id', userData['id'] ?? '');
    box.write('user_name', userData['name'] ?? '');
    box.write('user_email', userData['email'] ?? '');
    box.write('is_logged_in', true);
    box.write('isFirstTime', true);

    // ✅ Show success toast
    if (Get.context != null) {
      CustomToast.showSuccess(Get.context!, "Registration successful!", isTop: true);
    }

    // Delete old LoginController instance (to prevent textfield error)
    if (Get.isRegistered<LoginController>()) {
      Get.delete<LoginController>();
    }

    // Navigate to Login screen
    Get.offAllNamed(Routes.LOGIN);
  }

  @override
  void onClose() {
    fullName.close();
    email.close();
    phoneNumber.close();
    password.close();
    confirmPassword.close();
    super.onClose();
  }
}
