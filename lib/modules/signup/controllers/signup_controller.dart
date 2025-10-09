import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mannheal/all_url/url.dart';
import '../../../Apiservices/api.dart';
import '../../../constants/custom_loader.dart';
import '../../../constants/custom_snackbar.dart';
import '../../../constants/validation_utils.dart';
import '../../../routes/app_pages.dart';

class SignupController extends GetxController {
  // 🔹 Reactive fields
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
        showErrorSnackbar(response['message'] ?? 'Registration failed');
      }
    } catch (e) {
      hideCustomLoader();
      showErrorSnackbar('Error: ${e.toString()}');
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

    showSuccessSnackbar('Registration successful!');
    Get.offAllNamed(Routes.LOGIN);
  }

  // 🔹 Dispose method for cleanup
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
