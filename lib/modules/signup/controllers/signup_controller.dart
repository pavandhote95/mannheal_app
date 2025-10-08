import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../Apiservices/api.dart';
import '../../../constants/custom_loader.dart';
import '../../../constants/custom_snackbar.dart';
import '../../../constants/validation_utils.dart';
import '../../../routes/app_pages.dart';

class SignupController extends GetxController {
  // Form field observables
  final fullName = ''.obs;
  final email = ''.obs;
  final phoneNumber = ''.obs;
  final password = ''.obs;
  final confirmPassword = ''.obs;

  // Instance of ValidationService
  final ValidationService _validationService = ValidationService();

  Future<void> signUp() async {
    try {
      // Validate fields using ValidationService
      if (!_validationService.validateFields(
        fullName: fullName.value.trim(),
        email: email.value.trim(),
        phoneNumber: phoneNumber.value.trim(),
        password: password.value,
        confirmPassword: confirmPassword.value,
      )) return;

      showCustomLoader(); // Show custom loader

      // Prepare the request body
      final requestBody = {
        "name": fullName.value.trim(),
        "email": email.value.trim(),
        "mobile": phoneNumber.value.trim(),
        "password": password.value,
        "password_confirmation": confirmPassword.value
      };

      // Make the API call
      final response = await ApiService.post('register', requestBody);

      hideCustomLoader(); // Hide loader when done

      if (response['status'] == true) {
        _handleSuccessfulRegistration(response['data']);

      } else {
        showErrorSnackbar(response['message'] ?? 'Registration failed');
      }
    } catch (e) {
      hideCustomLoader();
      showErrorSnackbar('An error occurred: ${e.toString()}');
    }
  }

  void _handleSuccessfulRegistration(Map<String, dynamic> responseData) {
    final userData = responseData['user'] ?? {};

    // Store user data
    final box = GetStorage();
    box.write('token', responseData['token'] ?? '');
    box.write('user_id', userData['id'] ?? '');
    box.write('user_name', userData['name'] ?? '');
    box.write('user_email', userData['email'] ?? '');
    box.write('is_logged_in', true);
    box.write('isFirstTime', true);

    showSuccessSnackbar('Registration successful!');
    Get.offAndToNamed(Routes.LOGIN)  ;
  }
}