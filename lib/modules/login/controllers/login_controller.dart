import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../Apiservices/api.dart';
import '../../../constants/custom_loader.dart';
import '../../../constants/custom_snackbar.dart';
import '../../../constants/validation_utils.dart';
import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  final phoneNumber = ''.obs;
  final password = ''.obs;
  final ValidationService _validationService = ValidationService();
  final GetStorage _storage = GetStorage(); // Renamed for clarity
  final phoneFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  @override
  void onClose() {
    phoneFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }
Future<void> login() async {
  // ✅ Sidha BottomBar pe navigate
  Get.offAllNamed(Routes.BOTTOMBAR);
}


}
