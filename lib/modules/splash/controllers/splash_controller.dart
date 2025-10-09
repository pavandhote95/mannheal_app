import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    navigateToNextScreen();
  }

  /// Navigate to Login or BottomBar based on token
  Future<void> navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2)); // Optional: splash animation delay

    // ✅ Read user token from storage
    final String? token = box.read('token');

    if (token != null && token.isNotEmpty) {
      // ✅ User is logged in → navigate to BottomBar
      Get.offAllNamed(Routes.BOTTOMBAR);
    } else {
      // ✅ User not logged in → navigate to Login
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
